From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6.qtdeclarative: re-enable qml caching
Date: Thu, 05 Sep 2024 07:26:16 +0000
Message-ID: <339706.rc1744947114@nixpkgs.nixlore.dev>
In-Reply-To: <339706@nixpkgs.nixlore.dev>
References: <339706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339706#discussion_r1744947114
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/patches/qtdeclarative-use-nix-qml-compile-tag.patch b/pkgs/development/libraries/qt-6/patches/qtdeclarative-use-nix-qml-compile-tag.patch
> @@ -0,0 +1,18 @@
> [...]
> +@@ -15,9 +15,10 @@ function(qt_declarative_write_tag_header target_name)
> +         return()
> +     endif()
> + 
> +-    set(tag_file "${CMAKE_CURRENT_SOURCE_DIR}/../../.tag")
> +-    set(tag_contents "")
> +-    if(EXISTS "${tag_file}")
> ++    set(tag_contents "$ENV{NIXPKGS_QT6_QML_COMPILE_TAG}")

Why not make this a cmake define?
