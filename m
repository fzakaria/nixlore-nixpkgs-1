From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome & nixos/gdm: migration out of x11
Date: Mon, 14 Apr 2025 17:50:49 +0000
Message-ID: <392804.rc2042631472@nixpkgs.nixlore.dev>
In-Reply-To: <392804.patch.0b504d027a80@nixpkgs.nixlore.dev>
References: <392804@nixpkgs.nixlore.dev> <392804.patch.0b504d027a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392804#discussion_r2042631472
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
> @@ -41,13 +41,13 @@ let
> [...]
> +  setSessionScript = pkgs.callPackage ../x11/display-managers/account-service-util.nix { };
>  in
>  
>  {
>    imports = [
>      (lib.mkRenamedOptionModule
> -      [ "services" "xserver" "displayManager" "gdm" "autoLogin" "enable" ]
> +      [ "services" "displayManager" "gdm" "autoLogin" "enable" ]

Unless I'm missing something, I don't think the LHS of pre-existing rename aliases should be updated:

The LHS ("from" path) should stay as what it was when the rename was introduced, while the RHS ("to" path) should be updated to match the new option path.
