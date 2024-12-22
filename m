From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glib: move to by-name
Date: Sun, 22 Dec 2024 14:19:13 +0000
Message-ID: <367270.rc1894948546@nixpkgs.nixlore.dev>
In-Reply-To: <367270.rc1894941168@nixpkgs.nixlore.dev>
References: <367270@nixpkgs.nixlore.dev> <367270.rc1894941168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367270#discussion_r1894948546
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9298,7 +9298,7 @@ with pkgs;
>  
>    grantlee = libsForQt5.callPackage ../development/libraries/grantlee { };
>  
> -  glib = callPackage ../development/libraries/glib (let

We need to break the dependency cycle. I believe this is the closest thing to a standard way that still allows easily overriding the dependencies.
