From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulk_extractor: init at 2.0.6
Date: Mon, 01 Jan 2024 20:11:13 +0000
Message-ID: <277945.rc1439079382@nixpkgs.nixlore.dev>
In-Reply-To: <277945.patch.01d482f26acd@nixpkgs.nixlore.dev>
References: <277945@nixpkgs.nixlore.dev> <277945.patch.01d482f26acd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277945#discussion_r1439079382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bulk_extractor/package.nix b/pkgs/by-name/bu/bulk_extractor/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  postPatch = ''
> +      substituteInPlace src/Makefile.am \
> +            --replace "bin_PROGRAMS   = bulk_extractor test_be" "bin_PROGRAMS   = bulk_extractor"
> +  '';
> +
> +  enableParallelBuilding = true;
> +  nativeBuildInputs = [autoreconfHook];
> +  buildInputs = [ exiv2 flex libewf libxml2 openssl tre zlib ];

```suggestion
  nativeBuildInputs = [ autoreconfHook flex ];
  buildInputs = [ exiv2 ibewf libxml2 openssl tre zlib ];
```
flex is ususally run on the host to generate files
