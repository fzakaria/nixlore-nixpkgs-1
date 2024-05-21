From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/stalwart-mail: Add test for server version >= 0.7
Date: Tue, 21 May 2024 14:27:41 +0000
Message-ID: <313096.rc1608434868@nixpkgs.nixlore.dev>
In-Reply-To: <313096.patch.2c4128ea01c4@nixpkgs.nixlore.dev>
References: <313096@nixpkgs.nixlore.dev> <313096.patch.2c4128ea01c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313096#discussion_r1608434868
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
> @@ -70,7 +70,9 @@ in {
>        storage.lookup = mkDefault "db";
>        storage.blob = mkDefault "blob";
>        resolver.type = mkDefault "system";
> -      resolver.public-suffix = mkDefault ["https://publicsuffix.org/list/public_suffix_list.dat"];
> +      resolver.public-suffix = lib.mkDefault [
> +        "file://${pkgs.publicsuffix-list}/share/publicsuffix/public_suffix_list.dat"
> +      ];

Might want to split this change affecting the module's defaults to a separate commit.
