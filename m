From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide/nixos: remove `with lib;` part 5
Date: Tue, 03 Dec 2024 12:40:06 +0000
Message-ID: <335647.rc1867655556@nixpkgs.nixlore.dev>
In-Reply-To: <335647.patch.8d0fd7394626@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev> <335647.patch.8d0fd7394626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647#discussion_r1867655556
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
> @@ -19,13 +16,12 @@ in
> [...]
> +    security.pki.installCACerts = lib.mkEnableOption "installing CA certificates to the system" // {
>        default = true;
>        internal = true;
>      };
>  
> -    security.pki.useCompatibleBundle = mkEnableOption ''
> -      usage of a compatibility bundle.
> +    security.pki.useCompatibleBundle = lib.mkEnableOption ''usage of a compatibility bundle.

strange line join happened here
