From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: deprecate networking.extraHosts
Date: Wed, 04 Jun 2025 20:18:06 +0000
Message-ID: <413925.rc2127370886@nixpkgs.nixlore.dev>
In-Reply-To: <413925.patch.8005d4913f13@nixpkgs.nixlore.dev>
References: <413925@nixpkgs.nixlore.dev> <413925.patch.8005d4913f13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413925#discussion_r2127370886
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -198,7 +207,7 @@ in
>              allToString = set: lib.concatMapStrings (oneToString set) (lib.attrNames set);
>            in
>            pkgs.writeText "string-hosts" (allToString (lib.filterAttrs (_: v: v != [ ]) cfg.hosts));
> -        extraHosts = pkgs.writeText "extra-hosts" cfg.extraHosts;
> +        extraHosts = pkgs.writeText "extra-hosts" (cfg.extraHosts);

```suggestion
        extraHosts = pkgs.writeText "extra-hosts" cfg.extraHosts;
```
accident?
