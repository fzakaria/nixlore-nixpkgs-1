From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: add `installCheckPhase`
Date: Mon, 16 Oct 2023 19:23:05 +0000
Message-ID: <261429.r1680807887@nixpkgs.nixlore.dev>
In-Reply-To: <261429@nixpkgs.nixlore.dev>
References: <261429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261429#pullrequestreview-1680807887
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The implementation you are suggesting is straightforward and minimal 👍🏻

I tried to test this, and I believe I found one issue: `installCheck` is likely disabled in many configurations, and so you should consider additionally exposing `doInstallCheck`.

https://github.com/NixOS/nixpkgs/blob/c00c5163d211afa077872a6ffa038a35b5afeb42/pkgs/stdenv/generic/make-derivation.nix#L126-L128

The default for `doInstallCheck` is `false`. It can be overriden by setting `config.doCheckByDefault = true`. I tried this, but some derivation quite far away from my test in its dependency tree failed to build. I think it's unreasonable to expect consumers to set `config.doCheckByDefault`.
