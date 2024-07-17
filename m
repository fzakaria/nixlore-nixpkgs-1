From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pingvin-share: init at 0.29.0
Date: Wed, 17 Jul 2024 17:18:51 +0000
Message-ID: <287565.rc1681418391@nixpkgs.nixlore.dev>
In-Reply-To: <287565.rc1655290998@nixpkgs.nixlore.dev>
References: <287565@nixpkgs.nixlore.dev> <287565.rc1655290998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287565#discussion_r1681418391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pingvin-share/default.nix b/pkgs/servers/pingvin-share/default.nix
> @@ -17,4 +18,8 @@ recurseIntoAttrs {
>    backend = callPackage ./backend.nix { inherit src version; };
>  
>    frontend = callPackage ./frontend.nix { inherit src version; };
> +
> +  passthru.tests = {

passthru only really makes sense when used within a mkDerivation function, the backend.nix and frontend.nix files here.
