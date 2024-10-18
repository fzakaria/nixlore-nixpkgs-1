From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/virtualisation: add shared options, merge various diskSize options
Date: Fri, 18 Oct 2024 11:39:35 +0000
Message-ID: <341058.rc1806356045@nixpkgs.nixlore.dev>
In-Reply-To: <341058.rc1806178513@nixpkgs.nixlore.dev>
References: <341058@nixpkgs.nixlore.dev> <341058.rc1806178513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341058#discussion_r1806356045
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -15,6 +20,19 @@ in
>    imports = [
>      ../virtualisation/qemu-vm.nix
>  
> +    (lib.mkRenamedOptionModuleWith {
> +      sinceRelease = 2411;

Left the option in linux-vm-builder as-is after a rebase.

virtualisation.diskSize is already set there, so I don't think we need additional changes here?
