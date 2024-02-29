From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-ssh: Generate host keys if not set
Date: Thu, 29 Feb 2024 14:05:38 +0000
Message-ID: <292036.rc1507640436@nixpkgs.nixlore.dev>
In-Reply-To: <292036.patch.b96dfc2ec505@nixpkgs.nixlore.dev>
References: <292036@nixpkgs.nixlore.dev> <292036.patch.b96dfc2ec505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292036#discussion_r1507640436
X-GitHub-Login: jnsgruk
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

```suggestion
        Specify SSH host keys to import into the initrd.
        
        This option specifies the path, type and size of each key. See
        {manpage}`ssh-keygen(1)` for supported types and sizes.
        
        If left blank, keys will be automatically generated.
```
