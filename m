From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 1
Date: Thu, 29 Aug 2024 04:03:51 +0000
Message-ID: <335603.rc1735538089@nixpkgs.nixlore.dev>
In-Reply-To: <335603.r2267617055@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev> <335603.r2267617055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603#discussion_r1735538089
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logcheck.nix b/nixos/modules/services/logging/logcheck.nix
> @@ -43,19 +40,19 @@ let
>        };
>  
>    writeIgnoreCronRule = name: {level, user, regex, cmdline, ...}:
> -    let escapeRegex = escape (stringToCharacters "\\[]{}()^$?*+|.");
> +    let lib.escapeRegex = lib.escape (lib.stringToCharacters "\\[]{}()^$?*+|.");
>          cmdline_ = builtins.unsafeDiscardStringContext cmdline;
> -        re = if regex != "" then regex else if cmdline_ == "" then ".*" else escapeRegex cmdline_;
> +        re = if regex != "" then regex else if cmdline_ == "" then ".*" else lib.escapeRegex cmdline_;

revert or rename binding
