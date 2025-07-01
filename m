From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Tue, 01 Jul 2025 17:27:49 +0000
Message-ID: <410912.rc2178171875@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2177859047@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2177859047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2178171875
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -272,22 +211,195 @@ let
> [...]
> +          );
> +
> +          primitiveType = oneOf [
> +            int
> +            str
> +            bool
> +            section
> +          ];

Oh what, you can actually use a path in place of a submodule? I thought that might be what was happening but I’ve never seen that actually done anywhere so that was just a theory. I thought it was only possible in imports.

https://gist.github.com/2xsaiko/93b5a91c8e43109a15a865f7e000399d
