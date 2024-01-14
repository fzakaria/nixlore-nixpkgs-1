From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adtool: unbreak it
Date: Sun, 14 Jan 2024 10:07:26 +0000
Message-ID: <278676.rc1451699360@nixpkgs.nixlore.dev>
In-Reply-To: <278676.rc1443780844@nixpkgs.nixlore.dev>
References: <278676@nixpkgs.nixlore.dev> <278676.rc1443780844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278676#discussion_r1451699360
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/adtool/default.nix b/pkgs/tools/admin/adtool/default.nix
> @@ -1,46 +1,67 @@
> [...]
>  
> -stdenv.mkDerivation rec {
> +let
> +  inherit (lib) getDev getLib;
> +
> +  # adtools needs openldap 2.4.x
> +  openldap' = openldap.overrideAttrs (old: rec {
> +    version = "2.4.59";

well I suppose if we go this route it should get meta.knownVulnerabilities
