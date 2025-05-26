From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Mon, 26 May 2025 13:52:23 +0000
Message-ID: <410912.rc2107404289@nixpkgs.nixlore.dev>
In-Reply-To: <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2107404289
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -401,18 +283,104 @@ in
> [...]
> +              str
> +              bool
> +              (listOf valueType)
> +              section
> +            ])
> +            // {
> +              description = "Dovecot config value";
> +            };

```suggestion
          singleValueType = oneOf [int str bool section];

          valueType =
            nullOr (oneOf [
              singleValueType
              (listOf singleValueType)
            ])
            // {
              description = "Dovecot config value";
            };
```

Part of this says that valueType = listOf valueType which we shouldn't allow because it would allow values like [[[[[1]]]]] (right? what would that mean?). You need another nested type here to disallow nested lists.
