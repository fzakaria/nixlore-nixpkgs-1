From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mandoc: misc fixes and improvements
Date: Tue, 19 Mar 2024 16:29:13 +0000
Message-ID: <276527.rc1530717729@nixpkgs.nixlore.dev>
In-Reply-To: <276527.patch.ca5ddcf466e3@nixpkgs.nixlore.dev>
References: <276527@nixpkgs.nixlore.dev> <276527.patch.ca5ddcf466e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276527#discussion_r1530717729
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
> @@ -178,19 +203,14 @@ in
> [...]
>          do
>            [[ -d "$man_path" ]] && ${makewhatis} -T utf8 $man_path
>          done
>        '';
>  
>        # tell mandoc the paths containing man pages
> -      profileRelativeSessionVariables."MANPATH" = map (path: if builtins.substring 0 1 path != "/" then "/${path}" else path) cfg.manPath;
> +      profileRelativeSessionVariables."MANPATH" = cfg.manPath;

I wonder if we should gate this behind `lib.mkIf (cfg.manPath != [ ])`?
