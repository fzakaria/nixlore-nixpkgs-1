From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] acme: Add csr option
Date: Sun, 02 Feb 2025 20:02:11 +0000
Message-ID: <376334.rc1938566735@nixpkgs.nixlore.dev>
In-Reply-To: <376334.patch.754412b4ae61@nixpkgs.nixlore.dev>
References: <376334@nixpkgs.nixlore.dev> <376334.patch.754412b4ae61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376334#discussion_r1938566735
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -440,7 +441,7 @@ let
>          # Check if we can renew.
>          # We can only renew if the list of domains has not changed.
>          # We also need an account key. Avoids #190493
> -        if cmp -s domainhash.txt certificates/domainhash.txt && [ -e 'certificates/${keyName}.key' ] && [ -e 'certificates/${keyName}.crt' ] && [ -n "$(find accounts -name '${data.email}.key')" ]; then
> +        if cmp -s domainhash.txt certificates/domainhash.txt && [ -e ${certificateKey} ] && [ -e 'certificates/${keyName}.crt' ] && [ -n "$(find accounts -name '${data.email}.key')" ]; then

Preserve single quotes to help prevent misinterpretation of strings with spaces
```suggestion
        if cmp -s domainhash.txt certificates/domainhash.txt && [ -e '${certificateKey}' ] && [ -e 'certificates/${keyName}.crt' ] && [ -n "$(find accounts -name '${data.email}.key')" ]; then
```
