From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gex: refactor
Date: Thu, 05 Sep 2024 19:36:37 +0000
Message-ID: <339540.rc1746069116@nixpkgs.nixlore.dev>
In-Reply-To: <339540.patch.22ec7eeb94ce@nixpkgs.nixlore.dev>
References: <339540@nixpkgs.nixlore.dev> <339540.patch.22ec7eeb94ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339540#discussion_r1746069116
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gex/package.nix b/pkgs/by-name/ge/gex/package.nix
> @@ -29,9 +32,6 @@ rustPlatform.buildRustPackage rec {
>        darwin.apple_sdk.frameworks.Security
>      ];
>  
> -  # force the libgit2-sys crate to use the system libgit2 library
> -  LIBGIT2_NO_VENDOR = 1;

can you point to upstream `git2-rs` why we don't need this? my understanding is that this env needs to be set otherwise libgit2 will be compiled from vendored sources in the libgit2-sys crate
