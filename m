From: "nimish-ks" <nimish-ks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phase: init at 1.18.6
Date: Fri, 22 Nov 2024 08:26:53 +0000
Message-ID: <357946.rc1853478006@nixpkgs.nixlore.dev>
In-Reply-To: <357946.rc1853448822@nixpkgs.nixlore.dev>
References: <357946@nixpkgs.nixlore.dev> <357946.rc1853448822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357946#discussion_r1853478006
X-GitHub-Login: nimish-ks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/phase/default.nix b/pkgs/development/tools/phase/default.nix
> @@ -0,0 +1,89 @@
> +{ lib, stdenv, fetchurl, unzip, installShellFiles, makeWrapper, autoPatchelfHook, zlib, glibc}:
> +
> +let
> +  pname = "phase";
> +  version = "1.18.6"; # This will be auto-updated by update.sh
> +  hashes = builtins.fromJSON (builtins.readFile ./hashes.json);

switched to lib.importJSON.
