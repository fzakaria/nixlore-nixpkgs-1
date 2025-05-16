From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] acme: Add csr option
Date: Fri, 16 May 2025 09:19:45 +0000
Message-ID: <376334.rc2092681286@nixpkgs.nixlore.dev>
In-Reply-To: <376334.patch.754412b4ae61@nixpkgs.nixlore.dev>
References: <376334@nixpkgs.nixlore.dev> <376334.patch.754412b4ae61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376334#discussion_r2092681286
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -845,6 +856,18 @@ let
> [...]
> +          default = null;
> +          description = "Path to a Certificate Signing Request to use for fetching the certificate.";
> +        };
> +
> +        csrKey = lib.mkOption {
> +          type = lib.types.nullOr lib.types.str;
> +          default = null;
> +          description = "Path to a the Key of the matching Certificate Signing Request.";

```suggestion
          description = "Path to the private key to the matching certificate signing request.";
```
