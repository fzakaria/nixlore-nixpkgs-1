From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Fri, 03 Oct 2025 06:53:00 +0000
Message-ID: <421549.rc2400973667@nixpkgs.nixlore.dev>
In-Reply-To: <421549.patch.e744158bf0d6@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev> <421549.patch.e744158bf0d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#discussion_r2400973667
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -116,11 +78,28 @@ let
>        };
>  
>        ovmf = mkOption {
> -        type = ovmfModule;

Maybe I missed somthing, but we could just do `(mkRemovedOptionModule [ "virtualisation" "libvirtd" "ovmf" ])` and remove the module entirely? I think the assertion will anyway make the evaluation fail if this option is not set.

This would also mean we can get rid of the assertion.
