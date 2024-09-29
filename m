From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misskey: fix darwin build
Date: Sun, 29 Sep 2024 13:13:10 +0000
Message-ID: <336087.rc1780042899@nixpkgs.nixlore.dev>
In-Reply-To: <336087.rc1742557670@nixpkgs.nixlore.dev>
References: <336087@nixpkgs.nixlore.dev> <336087.rc1742557670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336087#discussion_r1780042899
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/misskey/package.nix b/pkgs/by-name/mi/misskey/package.nix
> @@ -27,6 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
>      fetchSubmodules = true;
>    };
>  
> +  buildInputs = lib.optionals stdenv.isDarwin [ xcbuild.xcrun ];

Thank you, fixed
