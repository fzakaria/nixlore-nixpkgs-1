From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] acme: Add csr option
Date: Sun, 02 Feb 2025 20:03:41 +0000
Message-ID: <376334.rc1938568021@nixpkgs.nixlore.dev>
In-Reply-To: <376334.patch.754412b4ae61@nixpkgs.nixlore.dev>
References: <376334@nixpkgs.nixlore.dev> <376334.patch.754412b4ae61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376334#discussion_r1938568021
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -963,6 +976,12 @@ in {
>              used for variables suffixed by "_FILE".
>            '';
>          }
> +        {
> +          assertion = lib.all (certOpts: (certOpts.csr == null && certOpts.csrKey == null) || (certOpts.csr != null && certOpts.csrKey != null) ) certs;
> +          message = ''
> +            Either both `security.acme.certs.${cert}.csr` and `security.acme.certs.${cert}.csrKey` need to be specified, or none.

(nit) I would change "none" to "null" for consistency with the value the user would actually have to set.
```suggestion
            Either both `security.acme.certs.${cert}.csr` and `security.acme.certs.${cert}.csrKey` need to be specified, or null.
```
