From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libblake3: split dev outputs from runtime
Date: Mon, 16 Jun 2025 13:11:02 +0000
Message-ID: <417077.rc2149975751@nixpkgs.nixlore.dev>
In-Reply-To: <417077.rc2149320973@nixpkgs.nixlore.dev>
References: <417077@nixpkgs.nixlore.dev> <417077.rc2149320973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417077#discussion_r2149975751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/modular/src/libutil/package.nix b/pkgs/tools/package-management/nix/modular/src/libutil/package.nix
> @@ -23,12 +24,14 @@ mkMesonLibrary (finalAttrs: {
> [...]
> +
>    buildInputs =
>      [
>        brotli
>      ]
>      ++ lib.optional (lib.versionAtLeast version "2.27") [
> -      libblake3
> +      (lib.getDev libblake3)

I thought so, too but it somehow fails. Maybe splicing is somewhere off?
