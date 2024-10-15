From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openafsServer: automatic extraction of authentication keys from Kerberos 5 service keytab
Date: Tue, 15 Oct 2024 11:28:37 +0000
Message-ID: <337101.rc1800987701@nixpkgs.nixlore.dev>
In-Reply-To: <337101.patch.b7338be07ab2@nixpkgs.nixlore.dev>
References: <337101@nixpkgs.nixlore.dev> <337101.patch.b7338be07ab2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337101#discussion_r1800987701
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/openafs/server.nix b/nixos/modules/services/network-filesystems/openafs/server.nix
> @@ -62,6 +62,68 @@ let
> [...]
> +
> +            # Import each key into the KeyFileExt database
> +            system("${openafsBin}/bin/asetkey add rxkad_krb5 " kvno " " enctype " ${cfgAuth.keytab} " princ)
> +        }
> +      '';
> +    in
> +    pkgs.writeShellScript "asetkey-script.sh" ''
> +      echo -e "rkt ${cfgAuth.keytab}\nlist -e" | ${pkgs.krb5}/bin/ktutil | \

Document that krb5 `ktutil` must be used here in a comment above the script to prevent future refactoring. (One could be tempted to point to `config.security.krb5.package`.)
