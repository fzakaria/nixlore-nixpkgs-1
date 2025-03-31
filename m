From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmware-workstation: 17.6.1 -> 17.6.3, switch to requireFile
Date: Mon, 31 Mar 2025 20:17:16 +0000
Message-ID: <393795.rc2021708943@nixpkgs.nixlore.dev>
In-Reply-To: <393795.rc2021171470@nixpkgs.nixlore.dev>
References: <393795@nixpkgs.nixlore.dev> <393795.rc2021171470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393795#discussion_r2021708943
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vmware/default.nix b/pkgs/os-specific/linux/vmware/default.nix
> @@ -9,15 +9,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "vmware-modules";
> -  version = "workstation-17.6.1-unstable-2024-10-12-${kernel.version}";
> +  version = "workstation-17.6.3-${kernel.version}";

The repo from which we get the vmware modules is third party (for mainline kernel compatibility patches) so it might not always have the latest version corresponding to the vmware workstation release (even though it *might* still work even if it's mismatched a little)
