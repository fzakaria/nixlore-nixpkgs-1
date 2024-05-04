From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: 0.14.1 -> 0.15.0; added feature checks
Date: Sat, 04 May 2024 15:27:22 +0000
Message-ID: <307726.rc1590006218@nixpkgs.nixlore.dev>
In-Reply-To: <307726.rc1590001195@nixpkgs.nixlore.dev>
References: <307726@nixpkgs.nixlore.dev> <307726.rc1590001195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307726#discussion_r1590006218
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/ironbar/package.nix b/pkgs/by-name/ir/ironbar/package.nix
> @@ -43,35 +49,44 @@ rustPlatform.buildRustPackage rec {
>      hicolor-icon-theme
>      gsettings-desktop-schemas
>      libxkbcommon
> -    openssl
> -  ];
> +  ] ++ (if hasFeature "http" then [ openssl ] else [ ])

fixed in https://github.com/NixOS/nixpkgs/pull/307726/commits/3567088dfebd8747ee10f028d1fddba07c69bf28, thanks!
