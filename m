From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-ssh: Generate host keys if not set
Date: Sat, 02 Mar 2024 09:51:25 +0000
Message-ID: <292036.rc1509938097@nixpkgs.nixlore.dev>
In-Reply-To: <292036.rc1507640436@nixpkgs.nixlore.dev>
References: <292036@nixpkgs.nixlore.dev> <292036.rc1507640436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292036#discussion_r1509938097
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
> @@ -53,16 +53,9 @@ in
> [...]
> -
> -        ```
> -        ssh-keygen -t rsa -N "" -f /etc/secrets/initrd/ssh_host_rsa_key
> -        ssh-keygen -t ed25519 -N "" -f /etc/secrets/initrd/ssh_host_ed25519_key
> -        ```
> +        NixOS can automatically generate SSH host keys. This option
> +        specifies the path, type and size of each key.See
> +        {manpage}`ssh-keygen(1)` for supported types and sizes.

Thanks, this is simpler
