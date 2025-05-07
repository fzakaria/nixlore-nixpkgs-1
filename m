From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: enable tests
Date: Wed, 07 May 2025 14:55:04 +0000
Message-ID: <404902.rc2077835737@nixpkgs.nixlore.dev>
In-Reply-To: <404902.patch.35333462dbe1@nixpkgs.nixlore.dev>
References: <404902@nixpkgs.nixlore.dev> <404902.patch.35333462dbe1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404902#discussion_r2077835737
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -791,8 +791,6 @@ stdenv.mkDerivation (finalAttrs: {
>      ]
>    );
>  
> -  doCheck = false; # fails a bunch of tests

Removing this will actually make this stay false - whether `doCheck` defaults to true or false depends on a few factors, and here it defaults to false (the output hash both with and without this PR are the same).

We'd need to set `doCheck = true` here instead.

I then do see a `mesonCheckPhase flags: --timeout-multiplier=0` line, and some garbled output, suggesting tests get run. I'm not sure it's all of them, but the exit code is 0.
