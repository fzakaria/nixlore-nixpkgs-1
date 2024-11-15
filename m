From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openafsServer: automatic extraction of authentication keys from Kerberos 5 service keytab
Date: Fri, 15 Nov 2024 00:35:08 +0000
Message-ID: <337101.rc1843047364@nixpkgs.nixlore.dev>
In-Reply-To: <337101.rc1842128458@nixpkgs.nixlore.dev>
References: <337101@nixpkgs.nixlore.dev> <337101.rc1842128458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337101#discussion_r1843047364
X-GitHub-Login: nessdoor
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

Sorry, you are very much right, I didn't think it through properly...
