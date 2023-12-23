From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam/u2f: implement RFC0042
Date: Sat, 23 Dec 2023 17:08:12 +0000
Message-ID: <276106.rc1435654886@nixpkgs.nixlore.dev>
In-Reply-To: <276106.patch.fcccfb9e48a3@nixpkgs.nixlore.dev>
References: <276106@nixpkgs.nixlore.dev> <276106.patch.fcccfb9e48a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276106#discussion_r1435654886
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -7,6 +7,7 @@ with lib;
>  
>  let
>  
> +  moduleArgsType = with types; attrsOf (nullOr (oneOf [ bool str int pathInStore ]));

nitpick: `moduleSettingsType` would be more consistent with the naming in the rest of this module. It uses `args` to refer to the `module-arguments` concept defined by PAM, and `settings` for the NixOS abstraction of key-value pairs.
