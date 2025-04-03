From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove darwin.apple_sdk.frameworks (1)
Date: Thu, 03 Apr 2025 16:37:59 +0000
Message-ID: <394183.rc2027387731@nixpkgs.nixlore.dev>
In-Reply-To: <394183.patch.973f359ee06f@nixpkgs.nixlore.dev>
References: <394183@nixpkgs.nixlore.dev> <394183.patch.973f359ee06f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394183#discussion_r2027387731
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/cegui/package.nix b/pkgs/by-name/ce/cegui/package.nix
> @@ -37,8 +36,6 @@ stdenv.mkDerivation {
>        expat
>      ]
>      ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -      darwin.apple_sdk.frameworks.Cocoa
> -      darwin.apple_sdk.frameworks.Foundation
>        libiconv
>      ];

This can also be removed; `libiconv` is included in the Darwin `stdenv` these days. (It means something on OpenBSD, I think, but there’s at least no reason to keep `lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ]` as‐is.)
