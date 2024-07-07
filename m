From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edk2: 202402 -> 202405
Date: Sun, 07 Jul 2024 14:52:59 +0000
Message-ID: <321143.rc1667710099@nixpkgs.nixlore.dev>
In-Reply-To: <321143.rc1667700029@nixpkgs.nixlore.dev>
References: <321143@nixpkgs.nixlore.dev> <321143.rc1667700029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321143#discussion_r1667710099
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
> @@ -48,29 +46,27 @@ edk2 = stdenv.mkDerivation rec {
> [...]
> -  srcWithVendoring = fetchFromGitHub {
> +  src = fetchFromGitHub {
>      owner = "tianocore";
>      repo = "edk2";
>      rev = "edk2-stable${edk2.version}";
>      fetchSubmodules = true;
> -    hash = "sha256-Nurm6QNKCyV6wvbj0ELdYAL7mbZ0yg/tTwnEJ+N18ng=";
> +    hash = "sha256-7vNodHocwqQiO0ZXtqo8lEOFyt8JkFHcAathEhrKWE0=";

The hash mismatch is caused by `edk2.src.postFetch` referencing `openssl.src`, so this will break whenever `openssl` is updated.  The last ofborg run on this PR was triggered before #317238 was merged into `master`.
