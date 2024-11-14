From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openafsServer: automatic extraction of authentication keys from Kerberos 5 service keytab
Date: Thu, 14 Nov 2024 12:21:08 +0000
Message-ID: <337101.rc1842128458@nixpkgs.nixlore.dev>
In-Reply-To: <337101.patch.b7338be07ab2@nixpkgs.nixlore.dev>
References: <337101@nixpkgs.nixlore.dev> <337101.patch.b7338be07ab2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337101#discussion_r1842128458
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/openafs/server.nix b/nixos/modules/services/network-filesystems/openafs/server.nix
> @@ -101,6 +167,44 @@ in {
> [...]
> +        principal =
> +           let
> +             defaultRealmPath = "security.krb5.settings.libdefaults.default_realm";
> +             defaultRealm = config."${defaultRealmPath}";
> +           in mkOption {
> +             default = "afs/${defaultRealm}@${lib.toUpper defaultRealm}";
> +             defaultText =
> +               literalExpression "afs/\${config.${defaultRealmPath}}>@\${toUpper config.${defaultRealmPath}}";

The cell name must still come from `cellName` and not assume `defaultRealmPath`. Also, `defaultRealmPath` is already in uppercase letters if it needs to be. Upcasing it unconditionally is wrong, because there might be instances where the Kerberos realm does not consist of all-upcase letters.
