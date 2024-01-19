From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxotron: fix build due to deprecated C stdint import in vendored dependency
Date: Fri, 19 Jan 2024 11:55:18 +0000
Message-ID: <281918.rc1458884242@nixpkgs.nixlore.dev>
In-Reply-To: <281918.patch.5ff0ef514f4a@nixpkgs.nixlore.dev>
References: <281918@nixpkgs.nixlore.dev> <281918.patch.5ff0ef514f4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281918#discussion_r1458884242
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/foxotron/default.nix b/pkgs/applications/graphics/foxotron/default.nix
> @@ -35,6 +35,10 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-s1eWZMVitVSP7nJJ5wXvnV8uI6yto7LmvlvocOwVAxw=";
>    };
>  
> +  patches = [
> +    ./switch-FBX-to-cpp11-stdint.patch

Instead of vendoring a patch, we should fetch it from assimp. Darwin seems to require at least one more patch as well.

```suggestion
    (fetchpatch {
      name = "0001-assimp-Include-cstdint-for-std-uint32_t.patch";
      url = "https://github.com/assimp/assimp/commit/108e3192a201635e49e99a91ff2044e1851a2953.patch";
      stripLen = 1;
      extraPrefix = "externals/assimp/";
      hash = "sha256-rk0EFmgeZVwvx3NJOOob5Jwj9/J+eOtuAzfwp88o+J4=";
    })
    (fetchpatch {
      name = "0002-assimp-Disable-diagnostic-for-LogStream-comparator.patch";
      url = "https://github.com/assimp/assimp/commit/58cae73401602a7ea8aaf61682a6215b8cdd25c3.patch";
      stripLen = 1;
      extraPrefix = "externals/assimp/";
      hash = "sha256-/jWv2G116wUaMi+F0SzRk1wgKu9nfJsWYTXYS2U76wE=";
    })
```
