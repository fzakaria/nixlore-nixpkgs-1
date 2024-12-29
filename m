From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] treewide/nixos: remove `with lib;` part 9
Date: Sun, 29 Dec 2024 22:40:13 +0000
Message-ID: <361257.rc1899203161@nixpkgs.nixlore.dev>
In-Reply-To: <361257.patch.42d6abce5058@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev> <361257.patch.42d6abce5058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257#discussion_r1899203161
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sslh.nix b/nixos/modules/services/networking/sslh.nix
> @@ -44,30 +41,30 @@ in
>        '';
>      };
>  
> -    listenAddresses = mkOption {
> -      type = with types; coercedTo str singleton (listOf str);
> +    listenAddresses = lib.mkOption {
> +      type = with lib.types; coercedTo str lib.singleton (listOf str);

`lib.singleton` was added by hand
