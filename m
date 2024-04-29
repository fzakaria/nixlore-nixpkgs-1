From: "JakeStanger" <JakeStanger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: 0.14.1 -> 0.15.0; added feature checks
Date: Mon, 29 Apr 2024 15:01:01 +0000
Message-ID: <307726.rc1583236280@nixpkgs.nixlore.dev>
In-Reply-To: <307726.patch.3567088dfebd@nixpkgs.nixlore.dev>
References: <307726@nixpkgs.nixlore.dev> <307726.patch.3567088dfebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307726#discussion_r1583236280
X-GitHub-Login: JakeStanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/ironbar/package.nix b/pkgs/by-name/ir/ironbar/package.nix
> @@ -44,6 +47,9 @@ rustPlatform.buildRustPackage rec {
>      gsettings-desktop-schemas
>      libxkbcommon
>      openssl
> +    luajit
> +    lua51Packages.lgi
> +    libpulseaudio

These packages are only required when the features are enabled - they are by default, so not a biggie, but it's possible to slim down a bit:

https://github.com/JakeStanger/ironbar/blob/d37547e046b50c418b6e388a249fd3e6aedfdd75/nix/default.nix#L57-L59
