From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide/nixos: remove `with lib;` part 5
Date: Tue, 03 Dec 2024 12:41:58 +0000
Message-ID: <335647.rc1867658198@nixpkgs.nixlore.dev>
In-Reply-To: <335647.patch.6f58cc224f09@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev> <335647.patch.6f58cc224f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647#discussion_r1867658198
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
> @@ -271,12 +269,12 @@ in
> [...]
> -            ${concatStringsSep "\n" (lists.flatten (map mkRule cfg.extraRules))}
> +            ${lib.concatStringsSep "\n" (lib.lists.lib.flatten (map mkRule cfg.extraRules))}
>  
>              # extraConfig
>              ${cfg.extraConfig}
>  
> -            # "root" is allowed to do anything.
> +            # "root" is allowed to do lib.anything.

revert
