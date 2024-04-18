From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs-tools: 1.4.1 -> 1.7.0
Date: Thu, 18 Apr 2024 16:03:37 +0000
Message-ID: <304761.rc1571027574@nixpkgs.nixlore.dev>
In-Reply-To: <304761.rc1570361465@nixpkgs.nixlore.dev>
References: <304761@nixpkgs.nixlore.dev> <304761.rc1570361465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304761#discussion_r1571027574
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -43,14 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
>      makeWrapper
>    ];
>  
> -  cargoRoot = "rust-src";
> -  cargoDeps = rustPlatform.importCargoLock {
> -    lockFile = ./Cargo.lock;
> -    outputHashes = {
> -      "bindgen-0.64.0" = "sha256-GNG8as33HLRYJGYe0nw6qBzq86aHiGonyynEM7gaEE4=";

> I tried building with `${src}/Cargo.lock`, didn't work as it would fail to find the file.

Nevermind, I should have used `finalAttrs.src`. Successfully built. Pushing.
