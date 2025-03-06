From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: switch to openexr_3
Date: Thu, 06 Mar 2025 14:34:52 +0000
Message-ID: <375774.rc1983470743@nixpkgs.nixlore.dev>
In-Reply-To: <375774.rc1982513000@nixpkgs.nixlore.dev>
References: <375774@nixpkgs.nixlore.dev> <375774.rc1982513000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375774#discussion_r1983470743
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -308,7 +307,7 @@ effectiveStdenv.mkDerivation {
>      glib
>      glog
>      pcre2
> -    protobuf_29
> +    protobuf_21

Ah yes I forgot to put a comment here: it's because of this: https://github.com/opencv/opencv/blob/b5f5540e8ab5f94afc43e30b77f42afb90635fe4/cmake/OpenCVFindProtobuf.cmake#L81C4-L81C17

basically, this errors happened when I try to build opencv : protobuf cannot be greater than 22 if `CMAKE_CXX_STANDARD` is less than 17. I assumed that nixpkgs' stdenv was in that case, so I downgraded protobuf. Maybe there's a better way?
