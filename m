From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-ssh: Generate host keys if not set
Date: Thu, 29 Feb 2024 15:55:09 +0000
Message-ID: <292036.rc1507811774@nixpkgs.nixlore.dev>
In-Reply-To: <292036.rc1507717956@nixpkgs.nixlore.dev>
References: <292036@nixpkgs.nixlore.dev> <292036.rc1507717956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292036#discussion_r1507811774
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
> @@ -135,6 +119,13 @@ in
>          HostKey ${initrdKeyPath path}
>        '')}
>  
> +      ${if cfg.hostKeys == [] then ''
> +        HostKey /etc/ssh/ssh_host_rsa_key
> +        HostKey /etc/ssh/ssh_host_ed25519_key
> +      '' else ''
> +        test

oh sorry should be resolved now
