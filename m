From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmware-workstation: 17.6.1 -> 17.6.3, switch to requireFile
Date: Mon, 31 Mar 2025 14:31:31 +0000
Message-ID: <393795.rc2021171470@nixpkgs.nixlore.dev>
In-Reply-To: <393795.patch.78678dc80327@nixpkgs.nixlore.dev>
References: <393795@nixpkgs.nixlore.dev> <393795.patch.78678dc80327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393795#discussion_r2021171470
X-GitHub-Login: gepbird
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

Nit: don't need to repeat the version, and overriding is simpler

```suggestion
  version = "workstation-${vmware-workstation.version}-${kernel.version}";
```
