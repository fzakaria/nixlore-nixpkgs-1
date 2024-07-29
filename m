From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda-git: remove incompatible patches, bump git
Date: Mon, 29 Jul 2024 15:48:41 +0000
Message-ID: <330693.rc1695466525@nixpkgs.nixlore.dev>
In-Reply-To: <330693.rc1695224026@nixpkgs.nixlore.dev>
References: <330693@nixpkgs.nixlore.dev> <330693.rc1695224026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330693#discussion_r1695466525
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/git.nix b/pkgs/games/cataclysm-dda/git.nix
> @@ -22,24 +22,6 @@ let
>        inherit rev sha256;
>      };
>  
> -    patches = [
> -      # Unconditionally look for translation files in $out/share/locale
> -      ./locale-path.patch

```
diff --git a/src/translations.cpp b/src/translations.cpp
--- a/src/translations.cpp
+++ b/src/translations.cpp
@@ -52,13 +52,11 @@ std::string locale_dir()
 #define CATA_IS_ON_BSD
 #endif

-#if !defined(__ANDROID__) && ((defined(__linux__) || defined(CATA_IS_ON_BSD) || (defined(MACOSX) && !defined(TILES))))
     if( !PATH_INFO::base_path().empty() ) {
         loc_dir = PATH_INFO::base_path() + "share/locale";
     } else {
         loc_dir = PATH_INFO::langdir();
     }
-#endif
 #endif // LOCALIZE
     return loc_dir;
 }
```

Patch for the git version of the package.
