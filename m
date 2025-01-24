From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 02:09:21 +0000
Message-ID: <365057.rc1927988750@nixpkgs.nixlore.dev>
In-Reply-To: <365057.r2571279521@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.r2571279521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1927988750
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -159,7 +159,7 @@ self: super:
>      ];
>      configureFlags = attrs.configureFlags or []
>        ++ malloc0ReturnsNullCrossFlag
> -      ++ lib.optional (stdenv.targetPlatform.useLLVM or false) "ac_cv_path_RAWCPP=cpp";
> +      ++ lib.optional (stdenv.cc.isClang && !stdenv.hostPlatform.isDarwin) "ac_cv_path_RAWCPP=cpp";

i don’t understand what’s going on here. If it’s Clang‐related, we should see it on Darwin.
