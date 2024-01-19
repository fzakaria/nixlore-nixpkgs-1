From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ikos: fix build with GCC 13
Date: Fri, 19 Jan 2024 21:33:15 +0000
Message-ID: <281451.rc1459811927@nixpkgs.nixlore.dev>
In-Reply-To: <281451.patch.df4ce118fd55@nixpkgs.nixlore.dev>
References: <281451@nixpkgs.nixlore.dev> <281451.patch.df4ce118fd55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281451#discussion_r1459811927
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/ikos/default.nix b/pkgs/development/tools/analysis/ikos/default.nix
> @@ -20,10 +20,12 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  patches = fetchpatch {
> +  patches = [ (fetchpatch {
>      url = "https://github.com/NASA-SW-VnV/ikos/commit/2e647432427b3f0dbb639e0371d976ab6406f290.patch";
>      hash = "sha256-ffzjlqEp4qp76Kwl5zpyQlg/xUMt8aLDSSP4XA4ndS8=";
> -  };
> +  })
> +    ./gcc-13.patch

```suggestion
    # https://github.com/NASA-SW-VnV/ikos/pull/262
    (fetchpatch {
      name = "gcc-13.patch";
      url = "https://github.com/NASA-SW-VnV/ikos/commit/73c816641fb9780f0d3b5e448510363a3cf21ce2.patch";
      hash = "";
     })
