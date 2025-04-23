From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: fixate the Linux version
Date: Wed, 23 Apr 2025 13:28:47 +0000
Message-ID: <401073.rc2056060738@nixpkgs.nixlore.dev>
In-Reply-To: <401073.patch.fb14fab9778f@nixpkgs.nixlore.dev>
References: <401073@nixpkgs.nixlore.dev> <401073.patch.fb14fab9778f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401073#discussion_r2056060738
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
> @@ -40,7 +40,9 @@ stdenv.mkDerivation (
>  
>      cmakeFlags =
>        args.cmakeFlags or [ ]
> -      ++ lib.optional stdenv.hostPlatform.isDarwin "-DQT_NO_XCODE_MIN_VERSION_CHECK=ON";
> +      ++ lib.optional stdenv.hostPlatform.isDarwin "-DQT_NO_XCODE_MIN_VERSION_CHECK=ON"
> +      # https://bugreports.qt.io/browse/QTBUG-136060
> +      ++ [ "-DCMAKE_SYSTEM_VERSION=" ];

This is like, extremely nitpicky, but I'd maybe flip the order of these?

```
cmakeFlags = [ "-DCMAKE_SYSTEM_VERSION=" ]
  ++ lib.optional stdenv.hostPlatform.isDarwin "-DQT_NO_XCODE_MIN_VERSION_CHECK=ON"
  ++ args.cmakeFlags or [];
```

just scans better to me?
