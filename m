From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: set min version to 13 on darwin
Date: Fri, 27 Dec 2024 20:29:02 +0000
Message-ID: <368538.rc1898702910@nixpkgs.nixlore.dev>
In-Reply-To: <368538.patch.84145f7bda3c@nixpkgs.nixlore.dev>
References: <368538@nixpkgs.nixlore.dev> <368538.patch.84145f7bda3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368538#discussion_r1898702910
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -73,6 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    depsBuildBuild = [ buildPackages.stdenv.cc ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin darwinSDK

Should be `buildPlatform`.
