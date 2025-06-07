From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: deprecate networking.extraHosts
Date: Sat, 07 Jun 2025 15:16:59 +0000
Message-ID: <413925.rc2133925017@nixpkgs.nixlore.dev>
In-Reply-To: <413925.rc2127370886@nixpkgs.nixlore.dev>
References: <413925@nixpkgs.nixlore.dev> <413925.rc2127370886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413925#discussion_r2133925017
X-GitHub-Login: JohnRTitor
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

Yep, thanks for catching that.
