From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixStatic: fix darwin build
Date: Mon, 18 Nov 2024 22:18:55 +0000
Message-ID: <356983.rc1847351195@nixpkgs.nixlore.dev>
In-Reply-To: <356983.rc1847225126@nixpkgs.nixlore.dev>
References: <356983@nixpkgs.nixlore.dev> <356983.rc1847225126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356983#discussion_r1847351195
X-GitHub-Login: Mic92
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

I don't think adding the package will actually cause the build to link against the framework. The issue I am adding these is that I see missing symbols when linking libcurl.
