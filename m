From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haproxy: 2.9.2 -> 2.9.3; Enable QUIC support
Date: Tue, 24 Oct 2023 13:34:12 +0000
Message-ID: <262401.c1777216757@nixpkgs.nixlore.dev>
In-Reply-To: <262401@nixpkgs.nixlore.dev>
References: <262401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262401#issuecomment-1777216757
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added some tests.

WolfSSL presumably requires a new release to get functioning HTTPS Client Certificate Authentication and I couldn't figure out if there's just a small patch to fix it between the 800+ commits that happened since the last release, so I think using it as default is only wise once that happens.
Sad, the performance difference is quite drastic!

No QUIC tests yet, as I couldn't seem to get them working at all.
`curlHTTP3` with the `--http3-only` flag didn't seem to want to connect.
QUIC does function with Chrome in all the supported implementations (apart from OpenSSL, which doesn't seem to have one).

I also can't seem to get cert auth under QUIC working at the moment, unsure what causes that. I opened an issue upstream: https://github.com/haproxy/haproxy/issues/2322
EDIT:  While assumed it was HAProxy's fault this time, it works flawlessly - this is Chrome's fault: https://bugs.chromium.org/p/chromium/issues/detail?id=1396207

This is unrelated to the test failure of non-cert-authed QUIC though.
I'll dig deeper.
