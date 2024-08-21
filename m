From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.pam: remove `with lib;`
Date: Wed, 21 Aug 2024 22:15:36 +0000
Message-ID: <336404.rc1725820477@nixpkgs.nixlore.dev>
In-Reply-To: <336404.patch.e32ec19edfbd@nixpkgs.nixlore.dev>
References: <336404@nixpkgs.nixlore.dev> <336404.patch.e32ec19edfbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336404#discussion_r1725820477
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1580,30 +1576,30 @@ in
> [...]
>          (catAttrs "rules")
> -        (concatMap attrValues)
> -        (concatMap attrValues)
> -        (filter (rule: rule.enable))
> +        (lib.concatMap lib.attrValues)
> +        (lib.concatMap lib.attrValues)
> +        (lib.filter (rule: rule.enable))
>          (catAttrs "modulePath")

wonder why this didn't need `lib.`...
