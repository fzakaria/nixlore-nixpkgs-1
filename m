From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Tue, 01 Jul 2025 11:44:36 +0000
Message-ID: <410912.rc2177381680@nixpkgs.nixlore.dev>
In-Reply-To: <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2177381680
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -625,37 +658,138 @@ in
> [...]
> +              name = "mailbox \"${m.name}\"";
> +              value = {
> +                inherit (m) auto autoexpunge;
> +                special_use = "\\${m.specialUse}";
> +              };
> +            }) (attrValues cfg.mailboxes)
> +          )
> +        );

I would just remove cfg.mailboxes, this does nothing worthwhile anymore.

(for this attr name escaping/quoting should work correctly!)
