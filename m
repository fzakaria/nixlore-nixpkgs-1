From: "znaniye" <znaniye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renode: use buildDotnetModule
Date: Sat, 07 Jun 2025 20:44:13 +0000
Message-ID: <413997.rc2134145260@nixpkgs.nixlore.dev>
In-Reply-To: <413997.rc2134102588@nixpkgs.nixlore.dev>
References: <413997@nixpkgs.nixlore.dev> <413997.rc2134102588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413997#discussion_r2134145260
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
> @@ -1,99 +1,110 @@
> [...]
> -  stdenv,
> -  lib,
>    fetchFromGitHub,
> -  fetchurl,
> -  autoPatchelfHook,
> +  fetchNuGet,
> +  glib,
> +  gtk-sharp-2_0,

Given that the build flow with `mono` is different from `dotnet`, we should be using `gtk-sharp-2.0`. Renode is set up to use GTK# 2 with `mono`, so the assemblies aren’t even found and the build fails.
