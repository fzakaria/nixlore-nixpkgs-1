From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3b: remove, refer users to k3b 24.08 (Qt 6)
Date: Tue, 29 Oct 2024 12:14:27 +0000
Message-ID: <351093.rc1820684132@nixpkgs.nixlore.dev>
In-Reply-To: <351093.patch.747f20bccf04@nixpkgs.nixlore.dev>
References: <351093@nixpkgs.nixlore.dev> <351093.patch.747f20bccf04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351093#discussion_r1820684132
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
> @@ -264,6 +263,8 @@ let
>        qmlkonsole = callPackage ./qmlkonsole.nix {};
>        telly-skout = callPackage ./telly-skout.nix {};
>        tokodon = callPackage ./tokodon.nix {};
> +    } // lib.optionalAttrs config.allowAliases {
> +      k3b = lib.trace "libsForQt5.k3b has been dropped in favor of kdePackages.k3b" kdePackages.k3b;

This should be `lib.warn` probably.
