From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.discourse: fix eval
Date: Sat, 26 Apr 2025 12:42:49 +0000
Message-ID: <401991.rc2061292655@nixpkgs.nixlore.dev>
In-Reply-To: <401991.patch.4e38abeb8af8@nixpkgs.nixlore.dev>
References: <401991@nixpkgs.nixlore.dev> <401991.patch.4e38abeb8af8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401991#discussion_r2061292655
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
> @@ -434,8 +434,8 @@ let
>        plugins = callPackage ./plugins/all-plugins.nix { inherit mkDiscoursePlugin; };
>        ruby = rubyEnv.wrappedRuby;
>        tests = import ../../../../nixos/tests/discourse.nix {
> -        inherit (stdenv) system;
> -        inherit pkgs;
> +        inherit lib;
> +        hostPkgs = stdenv.hostPlatform.pkgs;

I'm not sure if this is correct approach.
