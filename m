From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: Fix build
Date: Thu, 11 Apr 2024 00:51:34 +0000
Message-ID: <302892.rc1560241787@nixpkgs.nixlore.dev>
In-Reply-To: <302892.rc1558168192@nixpkgs.nixlore.dev>
References: <302892@nixpkgs.nixlore.dev> <302892.rc1558168192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302892#discussion_r1560241787
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/justbuild/package.nix b/pkgs/by-name/ju/justbuild/package.nix
> @@ -170,7 +172,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> -    broken = true; # last successful build 2024-01-26
> +    broken = stdenv.isDarwin;

It was previously build-able on darwin, the upstream package is build-able on darwin, but this packaging of it is not.

<https://nixos.org/manual/nixpkgs/unstable/#sec-allow-unsupported-system>
> If a program ought to work on a certain platform, but doesn’t, the platform should be included in meta.platforms, but marked as broken
