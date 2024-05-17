From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/shadow: introduce security.shadow.enable
Date: Fri, 17 May 2024 22:33:08 +0000
Message-ID: <312187.rc1605593179@nixpkgs.nixlore.dev>
In-Reply-To: <312187.rc1604538007@nixpkgs.nixlore.dev>
References: <312187@nixpkgs.nixlore.dev> <312187.rc1604538007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312187#discussion_r1605593179
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
> @@ -5,6 +5,7 @@ let
>  in
>  {
>    options = with lib.types; {
> +    security.shadow.enable = lib.mkEnableOption "the shadow authentication suite" // { default = true; };

Done. Yes, you could lock yourself out of your system. I've noted this is experimental to reflect that users shouldn't disable this unless they know what they're doing.
