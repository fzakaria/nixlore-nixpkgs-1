From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3b: remove, refer users to k3b 24.08 (Qt 6)
Date: Mon, 28 Oct 2024 06:05:13 +0000
Message-ID: <351093.rc1818422477@nixpkgs.nixlore.dev>
In-Reply-To: <351093.rc1818402438@nixpkgs.nixlore.dev>
References: <351093@nixpkgs.nixlore.dev> <351093.rc1818402438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351093#discussion_r1818422477
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
> @@ -96,7 +96,7 @@ let
>        incidenceeditor = callPackage ./incidenceeditor.nix {};
>        itinerary = callPackage ./itinerary.nix {};
>        juk = callPackage ./juk.nix {};
> -      k3b = callPackage ./k3b.nix {};
> +      k3b = if config.allowAliases then (callPackage ./k3b.nix {}) else (throw "libsForQt5.k3b no longer builds, use kdePackages.k3b instead");

Yes, with a warning, and if `allowAliases == false`, it should just not exist at all.
