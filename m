From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nix: simplify overrides, move out libgit2 patches
Date: Tue, 10 Dec 2024 14:23:32 +0000
Message-ID: <363834.rc1878192962@nixpkgs.nixlore.dev>
In-Reply-To: <363834.patch.250fffe34460@nixpkgs.nixlore.dev>
References: <363834@nixpkgs.nixlore.dev> <363834.patch.250fffe34460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363834#discussion_r1878192962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgit2/default.nix b/pkgs/development/libraries/libgit2/default.nix
> @@ -46,14 +47,31 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DCMAKE_LIBRARY_PATH=${stdenv.cc.libc}/lib"
>    ];
>  
> -  nativeBuildInputs = [ cmake python3 pkg-config ];
> +  nativeBuildInputs = [ cmake python3 pkg-config ] ++ lib.optionals (!stdenv.hostPlatform.isWindows) [
> +    # Needed for `git apply`; see `prePatch`
> +    buildPackages.gitMinimal

Isn't splicing done here automatically?
