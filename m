From: "sarahsturgeon" <sarahsturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs CI is failling with "429 (Too Many Requests)."
Date: Wed, 23 Jul 2025 23:31:26 +0000
Message-ID: <329980.c3111278978@nixpkgs.nixlore.dev>
In-Reply-To: <329980@nixpkgs.nixlore.dev>
References: <329980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329980#issuecomment-3111278978
X-GitHub-Login: sarahsturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We hit this from time to time in our buildkite runs.

I'm not experienced with nix, but I dug in pretty deep; it seemed to me like the best way to address this was to tack on a `--header "Authorization: ghp_token"` to whatever curl request it's doing to `api.github.com/github.com`.

I tried `access-tokens: (api.)github.com:gh_token` in the config, I also tried `NIX_CURL_FLAGS` but neither seemed to make it to the curl request for the `import` call. _(also messed around with `curlOpts` but it seems like that's specifically for manual `fetchUrl`s?)_

Anyway, in other CI situations we'd hit github 429's and the simple answer was to give it a token, which gives you plenty of headroom to make frequent requests (even if you're running on a shared build environment where lots of other projects also hit github).

Is there any easy way to do this?


(I can move this elsewhere, I know this is about nixpkgs' CI specifically but felt this could still be helpful/relevant)
