From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dave 0.5.0 and mark as unmaintained
Date: Sun, 22 Oct 2023 14:49:41 +0000
Message-ID: <262563.rc1367918864@nixpkgs.nixlore.dev>
In-Reply-To: <262563.rc1367812567@nixpkgs.nixlore.dev>
References: <262563@nixpkgs.nixlore.dev> <262563.rc1367812567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262563#discussion_r1367918864
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4996,7 +4996,7 @@ with pkgs;
>  
>    datovka = libsForQt5.callPackage ../applications/networking/datovka { };
>  
> -  dave = callPackage ../servers/http/dave { };
> +  dave = lib.warn "dave is unmaintained and will be removed in a future release" (callPackage ../servers/http/dave { });

I can imagine a way: something like "if Nixpkgs release version is at least 24.01 then append the lib.warn else leave it as is".

Ugly and a bit impure, but it guarantees that everyone will receive the dreadful warning next year :)
