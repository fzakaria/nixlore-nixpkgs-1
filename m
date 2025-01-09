From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gittyup: Fix build with GCC 14
Date: Thu, 09 Jan 2025 07:42:05 +0000
Message-ID: <372123.rc1908292819@nixpkgs.nixlore.dev>
In-Reply-To: <372123.patch.4d920907ce66@nixpkgs.nixlore.dev>
References: <372123@nixpkgs.nixlore.dev> <372123.patch.4d920907ce66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372123#discussion_r1908292819
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gittyup/default.nix b/pkgs/applications/version-management/gittyup/default.nix
> @@ -29,29 +29,35 @@ stdenv.mkDerivation rec {
> [...]
> -    # upstream uses its own fork of libgit2 as of 1.2.2, however this may change in the future
> -    # "-DUSE_SYSTEM_LIBGIT2=ON"
> -    "-DUSE_SYSTEM_LIBSSH2=ON"
> -    "-DUSE_SYSTEM_LUA=ON"
> -    "-DUSE_SYSTEM_OPENSSL=ON"
> -    "-DENABLE_UPDATE_OVER_GUI=OFF"
> -  ];
> +  patches = [ ./0001-Fix-incorrect-order-of-argument-to-calloc-345.patch ];

```suggestion
  patches = [
    # Fix GCC 14 build error (remove for next update)
    # https://github.com/Murmele/Gittyup/pull/759
    ./0001-Fix-incorrect-order-of-argument-to-calloc-345.patch
  ];
```
