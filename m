From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcl: init at 0.8.5
Date: Sun, 07 Apr 2024 12:10:37 +0000
Message-ID: <302285.rc1554955083@nixpkgs.nixlore.dev>
In-Reply-To: <302285.patch.cc73232c885f@nixpkgs.nixlore.dev>
References: <302285@nixpkgs.nixlore.dev> <302285.patch.cc73232c885f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302285#discussion_r1554955083
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcl/package.nix b/pkgs/by-name/kc/kcl/package.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchurl, lib }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "kcl";
> +  version = "0.8.4";
> +
> +  src = if stdenv.isDarwin && stdenv.isAarch64 then fetchurl {

When having this many sources, it might be advisable to create a `sources.json` and then read the URL endings and hashes from there. For reference, see e.g. the `tabnine` package.
