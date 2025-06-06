From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postfix: replace tls cert/key options and allow removing settings from rendered main.cf
Date: Fri, 06 Jun 2025 12:44:37 +0000
Message-ID: <413427.rc2132130146@nixpkgs.nixlore.dev>
In-Reply-To: <413427.patch.3cb8d47c1ae9@nixpkgs.nixlore.dev>
References: <413427@nixpkgs.nixlore.dev> <413427.patch.3cb8d47c1ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413427#discussion_r2132130146
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -47,7 +51,19 @@ let
> [...]
> -    lib.concatStringsSep "\n" (lib.mapAttrsToList mkEntry cfg.config) + "\n" + cfg.extraConfig;
> +    lib.concatStringsSep "\n" (
> +      lib.mapAttrsToList mkEntry (
> +        lib.filterAttrsRecursive (
> +          _: value:
> +          !lib.elem value [
> +            null
> +            [ ]

I just had a quick look through postconf(5) to see if it would ever be desirable to set an empty list, and I found `authorized_submit_users`, where the default is non-empty.  With that in mind, would it be better to only do this for null?
