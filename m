From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Fri, 14 Mar 2025 16:15:33 +0000
Message-ID: <372979.rc1995862209@nixpkgs.nixlore.dev>
In-Reply-To: <372979.patch.8a641ddffed5@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev> <372979.patch.8a641ddffed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#discussion_r1995862209
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-ssh-proxy.nix b/nixos/tests/systemd-ssh-proxy.nix
> @@ -0,0 +1,76 @@
> [...]
> +      users.users = {
> +        root.openssh.authorizedKeys.keys = [ snakeOilEd25519PublicKey ];
> +        nixos = {
> +          isNormalUser = true;
> +        };
> +      };
> +      systemd.services.test-vm = {
> +        script = "${lib.getExe qemu} --nographic -smp 1 -m 512 -cdrom ${iso}/iso/nixos.iso -device vhost-vsock-pci,guest-cid=3 -smbios type=11,value=\"io.systemd.credential:ssh.authorized_keys.root=${snakeOilEd25519PublicKey}\"";

I love this worked example of how to do this. One of the huge benefits of tests is just showing how to do things.
