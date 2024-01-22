From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ikos: fix build with GCC 13
Date: Mon, 22 Jan 2024 03:21:34 +0000
Message-ID: <281451.rc1461314216@nixpkgs.nixlore.dev>
In-Reply-To: <281451.patch.df4ce118fd55@nixpkgs.nixlore.dev>
References: <281451@nixpkgs.nixlore.dev> <281451.patch.df4ce118fd55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281451#discussion_r1461314216
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/ikos/default.nix b/pkgs/development/tools/analysis/ikos/default.nix
> @@ -20,10 +20,18 @@ stdenv.mkDerivation rec {
>      hash = "sha256-scaFkUhCkIi41iR6CGPbEndzXkgqTKMb3PDNvhgVbCE=";
>    };
>  
> -  patches = fetchpatch {
> +  patches = [ (fetchpatch {

nit: Maybe these could be indented?

```nix
  patches = [
    (fetchpatch {
      url = "https://github.com/NASA-SW-VnV/ikos/commit/2e647432427b3f0dbb639e0371d976ab6406f290.patch";
      hash = "sha256-ffzjlqEp4qp76Kwl5zpyQlg/xUMt8aLDSSP4XA4ndS8=";
    })
    # Fix build with GCC 13
    # https://github.com/NASA-SW-VnV/ikos/pull/262
    (fetchpatch {
      name = "gcc-13.patch";
      url = "https://github.com/NASA-SW-VnV/ikos/commit/73c816641fb9780f0d3b5e448510363a3cf21ce2.patch";
      hash = "sha256-bkeSAtxrL+z+6QNiGOWSg7kN8XiZqMxlJiu5Dquhca0=";
    })
  ];
```
