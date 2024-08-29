From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.sudo-rs: remove `with lib;`
Date: Thu, 29 Aug 2024 22:06:03 +0000
Message-ID: <338044.rc1737269249@nixpkgs.nixlore.dev>
In-Reply-To: <338044.rc1735390422@nixpkgs.nixlore.dev>
References: <338044@nixpkgs.nixlore.dev> <338044.rc1735390422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338044#discussion_r1737269249
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sudo-rs.nix b/nixos/modules/security/sudo-rs.nix
> @@ -76,15 +73,15 @@ in
> [...]
>  
> -    extraRules = mkOption {
> +    extraRules = lib.mkOption {
>        description = ''
>          Define specific rules to be in the {file}`sudoers` file.
>          More specific rules should come after more general ones in order to
> -        yield the expected behavior. You can use mkBefore/mkAfter to ensure
> +        yield the expected behavior. You can use lib.mkBefore/mkAfter to ensure

Put it in backticks (`lib.mkBefore`/`lib.mkAfter`) and you have yourself a deal.
