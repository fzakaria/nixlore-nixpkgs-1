From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] acme: Add csr option
Date: Fri, 16 May 2025 09:23:06 +0000
Message-ID: <376334.rc2092686889@nixpkgs.nixlore.dev>
In-Reply-To: <376334.patch.754412b4ae61@nixpkgs.nixlore.dev>
References: <376334@nixpkgs.nixlore.dev> <376334.patch.754412b4ae61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376334#discussion_r2092686889
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -1113,6 +1136,17 @@ in
> [...]
> +            {
> +              assertion = lib.all (
> +                certOpts:
> +                (certOpts.csr == null && certOpts.csrKey == null)
> +                || (certOpts.csr != null && certOpts.csrKey != null)
> +              ) certs;
> +              message = ''
> +                Either both `security.acme.certs.${cert}.csr` and `security.acme.certs.${cert}.csrKey` need to be specified, or null.

```suggestion
                When passing a certificate signing request both `security.acme.certs.${cert}.csr` and `security.acme.certs.${cert}.csrKey` need to be set.
```

I think this is a bit clearer, since when one of them is set the intent is probably to configure a CSR.
