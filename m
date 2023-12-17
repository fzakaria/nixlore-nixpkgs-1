From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pcscd: Add extraArgs option
Date: Sun, 17 Dec 2023 00:29:38 +0000
Message-ID: <274662.rc1428976641@nixpkgs.nixlore.dev>
In-Reply-To: <274662.r1785321815@nixpkgs.nixlore.dev>
References: <274662@nixpkgs.nixlore.dev> <274662.r1785321815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274662#discussion_r1428976641
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
> @@ -25,7 +26,16 @@ stdenv.mkDerivation rec {
>      hash = "sha256-nuP5szNTdWIXeJNVmtT3uNXCPr6Cju9TBWwC2xQEnQg=";
>    };
>  
> -  patches = [ ./no-dropdir-literals.patch ];
> +  patches = [
> +    ./no-dropdir-literals.patch
> +    # This patch enables polkit to deny access to specific readers without terminating the entire connection
> +    # Estimated to be released in Version >=2.0.1

That version got already released https://github.com/LudovicRousseau/PCSC/releases/tag/2.0.1
