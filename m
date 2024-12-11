From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.4.0 -> 0.4.0-unstable-2024-12-08
Date: Wed, 11 Dec 2024 00:23:51 +0000
Message-ID: <362772.rc1879130197@nixpkgs.nixlore.dev>
In-Reply-To: <362772.rc1877298535@nixpkgs.nixlore.dev>
References: <362772@nixpkgs.nixlore.dev> <362772.rc1877298535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362772#discussion_r1879130197
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
> @@ -127,15 +123,17 @@ stdenv.mkDerivation (finalAttrs: {
>        $out/bin/shadps4
>    '';
>  
> -  passthru.updateScript = unstableGitUpdater {
> -    tagFormat = "v.*";
> -    tagPrefix = "v.";
> +  passthru = {
> +    tests.openorbis-example = nixosTests.shadps4;

> The test already sets a meta.platforms, isn't that fine?

In that case, yeah. This is actually the first time I've seen that 😆
