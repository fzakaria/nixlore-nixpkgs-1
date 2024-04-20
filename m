From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/qemu-vm: add option to specify security model to use for a shared directory
Date: Sat, 20 Apr 2024 16:24:39 +0000
Message-ID: <287821.rc1573333258@nixpkgs.nixlore.dev>
In-Reply-To: <287821.rc1573331925@nixpkgs.nixlore.dev>
References: <287821@nixpkgs.nixlore.dev> <287821.rc1573331925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287821#discussion_r1573333258
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -1091,6 +1103,7 @@ in
>        nix-store = mkIf cfg.mountHostNixStore {
>          source = builtins.storeDir;
>          target = "/nix/store";
> +        securityModel = "none";
>        };
>        xchg = {
>          source = ''"$TMPDIR"/xchg'';

and also `shared`, that are part of the mechanism to allow NixOS tests to export stuff from the VM.
The `certs` is unrelated and most likely meant to be used when the VM is not sandboxed, but since /etc/ssl/certs only has read-only files, it's probably better to use `none` here as well.
