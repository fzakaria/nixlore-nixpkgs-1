From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curaengine: fix build with GCC 13
Date: Tue, 16 Jan 2024 09:22:57 +0000
Message-ID: <281140.rc1453145600@nixpkgs.nixlore.dev>
In-Reply-To: <281140.patch.37a32b1e5ac0@nixpkgs.nixlore.dev>
References: <281140@nixpkgs.nixlore.dev> <281140.patch.37a32b1e5ac0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281140#discussion_r1453145600
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/curaengine/default.nix b/pkgs/applications/misc/curaengine/default.nix
> @@ -16,6 +16,9 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [ "-DCURA_ENGINE_VERSION=${version}" ];
>  
> +  # TODO already fixed in master, remove in next release
> +  patches = [ ./missing-import-cstdint-when-gcc-13.diff ];
> +

```suggestion
  # TODO already fixed in master, remove in next release
  patches = [
    (fetchpatch {
      url = "https://github.com/Ultimaker/CuraEngine/commit/de60e86a6ea11cb7d121471b5dd192e5deac0f3d.patch";
      hash = "";
      includes = [ "src/utils/math.h" ];
    })
  ];

```

using [fetchpatch](https://nixos.org/manual/nixpkgs/stable/#fetchpatch) is preferred if there is an upstream patch, which there is.
