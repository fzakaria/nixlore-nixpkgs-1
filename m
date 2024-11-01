From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/roundcube: add example for `database.passwordFile`
Date: Fri, 01 Nov 2024 12:07:17 +0000
Message-ID: <348166.rc1825747534@nixpkgs.nixlore.dev>
In-Reply-To: <348166.rc1825705123@nixpkgs.nixlore.dev>
References: <348166@nixpkgs.nixlore.dev> <348166.rc1825705123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348166#discussion_r1825747534
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -55,7 +55,12 @@ in
>          default = "";
>        };
>        passwordFile = lib.mkOption {
> -        type = lib.types.str;
> +        type = lib.types.path;

I'm not exactly sure where you want me to update the usage. Just to make sure we're talking about the same thing, `lib.types.path` checks that there is a `/` at the start of the string and should not be confused with the nix path datatype. I don't think this change should cause any breakage.

https://github.com/NixOS/nixpkgs/blob/08676415f55581c957d57392e5479b245ac4407c/lib/types.nix#L525-L530
