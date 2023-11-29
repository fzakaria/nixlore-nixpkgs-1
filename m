From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Jitsi
Date: Wed, 29 Nov 2023 14:43:56 +0000
Message-ID: <268636.c1832030570@nixpkgs.nixlore.dev>
In-Reply-To: <268636@nixpkgs.nixlore.dev>
References: <268636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268636#issuecomment-1832030570
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I checked the changelog for sd but i couldnt see anything related.

`1.0.0` started to return a proper non-zero exit code when a replacement fails.
See https://github.com/chmln/sd/pull/186

`sd`@`0.7.6` (successful, with errors):
```
Error processing static/404.html: Permission denied (os error 13) at path "/build/static/.tmpijC4qJ"
Error processing static/authError.html: Permission denied (os error 13) at path "/build/static/.tmpObojfU"
Error processing static/close.html: Permission denied (os error 13) at path "/build/static/.tmpWsC7vW"
Error processing static/close2.html: Permission denied (os error 13) at path "/build/static/.tmp6S3N7c"
Error processing static/dialInInfo.html: Permission denied (os error 13) at path "/build/static/.tmpL74SZO"
Error processing static/msredirect.html: Permission denied (os error 13) at path "/build/static/.tmp8W8OzG"
Error processing static/oauth.html: Permission denied (os error 13) at path "/build/static/.tmpvw1RWl"
Error processing static/offline.html: Permission denied (os error 13) at path "/build/static/.tmp2gm87h"
Error processing static/prejoin.html: Permission denied (os error 13) at path "/build/static/.tmpxSfBYm"
Error processing static/recommendedBrowsers.html: Permission denied (os error 13) at path "/build/static/.tmpZsJLX4"
Error processing static/settingsToolbarAdditionalContent.html: Permission denied (os error 13) at path "/build/static/.tmpIhx6cW"
Error processing static/welcomePageAdditionalCard.html: Permission denied (os error 13) at path "/build/static/.tmpTAWocS"
Error processing static/welcomePageAdditionalContent.html: Permission denied (os error 13) at path "/build/static/.tmp4kMnZh"
/nix/store/81f9ff2ghb6inq3xw65i6f6y5shv156i-templated-jitsi-meet
```

`sd`@`1.0.0` (hard-errors):
```
error: failed processing files:
        FailedJobs(
        "static/404.html": Permission denied (os error 13) at path "/build/static/.tmpRMzDXu"
)
```

Which leads me to believe this has been broken for a long time. It's just that no-one noticed, as it used to """silently""" error.

---



> @emilylange do you have suggestions for how to improve the caddyfile ?

Given the Caddyfile currently is
```Caddyfile
handle /http-bind {
  header Host ${cfg.hostName}
  reverse_proxy 127.0.0.1:5280
}
handle /xmpp-websocket {
  reverse_proxy 127.0.0.1:5280
}
handle {
  templates
  root * ${templatedJitsiMeet}
  try_files {path} {path}
  try_files {path} /index.html
  file_server
}
```

> `header Host ${cfg.hostName}`

This is passed by default and shouldn't be needed. See https://caddyserver.com/docs/caddyfile/directives/reverse_proxy#defaults

And given `/http-bind` and `/xmpp-websocket` have the same upstream, they could get merged into a single block (but this is more of a nitpick). Or their `handle` could be dropped entirely (and passed directly into `reverse_proxy`).

So my initial

> The resulting `Caddyfile` certainly provides lots of room for improvement.

isn't that fair and I should have phrased this differently. Sorry @happysalada.
