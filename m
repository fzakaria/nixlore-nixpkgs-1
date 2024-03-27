From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duplicity: 0.8.23 -> 2.2.3
Date: Wed, 27 Mar 2024 13:25:37 +0000
Message-ID: <299405.rc1541104007@nixpkgs.nixlore.dev>
In-Reply-To: <299405.rc1540570421@nixpkgs.nixlore.dev>
References: <299405@nixpkgs.nixlore.dev> <299405.rc1540570421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299405#discussion_r1541104007
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/duplicity/default.nix b/pkgs/tools/backup/duplicity/default.nix
> @@ -80,51 +82,50 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -  #
> -  # > OSError: out of pty devices
> -  doCheck = !stdenv.isDarwin;
> +  doCheck = true;
> +
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = self;

Actually, on further investigation, there are some places that do something similar to this.  One recent one:

https://github.com/ck3d/nixpkgs/blob/fe7b1a0628d4c20fdf54c6f0f1fd97488dd2f63f/pkgs/by-name/lo/local-ai/package.nix#L276

That would presumably because `buildGoModule` has the same limitation.

It should actually work for `override`, but not `overrideAttrs`.
