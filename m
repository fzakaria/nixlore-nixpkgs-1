From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixStatic: fix darwin build
Date: Mon, 18 Nov 2024 20:26:42 +0000
Message-ID: <356983.rc1847225126@nixpkgs.nixlore.dev>
In-Reply-To: <356983.patch.c0a2b079affe@nixpkgs.nixlore.dev>
References: <356983@nixpkgs.nixlore.dev> <356983.patch.c0a2b079affe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356983#discussion_r1847225126
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
> @@ -174,6 +189,8 @@ self = stdenv.mkDerivation {
>      (darwinMinVersionHook "10.13")
>    ];
>  
> +  NIX_LDFLAGS = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic)
> +      "-framework CoreFoundation -framework SystemConfiguration";

Other packages use `buildInputs` for this, and actual `CoreFoundation` (etc.) packages.
