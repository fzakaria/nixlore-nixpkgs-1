From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 1
Date: Thu, 29 Aug 2024 04:04:13 +0000
Message-ID: <335603.rc1735538296@nixpkgs.nixlore.dev>
In-Reply-To: <335603.r2267617055@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev> <335603.r2267617055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603#discussion_r1735538296
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -1,33 +1,30 @@
> [...]
>  let
>    cfg = config.services.logrotate;
>  
>    generateLine = n: v:
>      if builtins.elem n [ "files" "priority" "enable" "global" ] || v == null then null
>      else if builtins.elem n [ "frequency" ] then "${v}\n"
> -    else if builtins.elem n [ "firstaction" "lastaction" "prerotate" "postrotate" "preremove" ]
> +    else if builtins.elem n [ "firstaction" "lib.lastaction" "prerotate" "postrotate" "preremove" ]

revert
