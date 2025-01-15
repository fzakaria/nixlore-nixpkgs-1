From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Wed, 15 Jan 2025 05:49:41 +0000
Message-ID: <303849.rc1915975761@nixpkgs.nixlore.dev>
In-Reply-To: <303849.rc1915865794@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev> <303849.rc1915865794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#discussion_r1915975761
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -176,155 +176,104 @@ let
> [...]
> -  # - pkgsi686Linux
> -  otherPackageSets = self: super: {
> +  # these will instantiate a new version of allPackages.
> +  otherPackageSets = let
> +    mkPkgs = name: fn: nixpkgsFun (prevArgs: let nixpkgsArgs = fn prevArgs; in nixpkgsArgs // {
> +      overlays = [
> +        (self': super': {
> +          "${name}" = super';

FYI, max-call-depth is a relatively recent addition to Nix, and the limit of 10000 was set arbitrarily.
