From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: fix cross-compilation for Darwin
Date: Wed, 09 Oct 2024 00:39:45 +0000
Message-ID: <346954.rc1792650609@nixpkgs.nixlore.dev>
In-Reply-To: <346954.rc1790107355@nixpkgs.nixlore.dev>
References: <346954@nixpkgs.nixlore.dev> <346954.rc1790107355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346954#discussion_r1792650609
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/boost-build/default.nix b/pkgs/development/tools/boost-build/default.nix
> @@ -40,6 +40,9 @@ stdenv.mkDerivation {
>    postPatch = ''
>      substituteInPlace src/build-system.jam \
>      --replace "default-toolset = darwin" "default-toolset = clang-darwin"

Latest push drops this replacement because it fails with `--replace-fail`. It appears upstream has made clang the default.
