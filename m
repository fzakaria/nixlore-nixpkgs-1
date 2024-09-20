From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjfx17: fix build with Ruby 3
Date: Fri, 20 Sep 2024 01:44:07 +0000
Message-ID: <343130.rc1767809265@nixpkgs.nixlore.dev>
In-Reply-To: <343130.patch.1db3e7534b8d@nixpkgs.nixlore.dev>
References: <343130@nixpkgs.nixlore.dev> <343130.patch.1db3e7534b8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343130#discussion_r1767809265
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/17/default.nix b/pkgs/development/compilers/openjdk/openjfx/17/default.nix
> @@ -48,6 +48,9 @@ in stdenv.mkDerivation {
>        -i modules/javafx.web/src/main/native/Source/bmalloc/bmalloc/Heap.cpp \
>           modules/javafx.web/src/main/native/Source/bmalloc/bmalloc/IsoSharedPageInlines.h
>  
> +    substituteInPlace modules/javafx.web/src/main/native/Source/JavaScriptCore/offlineasm/parser.rb \
> +      --replace "File.exists?" "File.exist?"

```suggestion
      --replace-fail "File.exists?" "File.exist?"
```

--replace is deprecated and replaced with more specific flags
