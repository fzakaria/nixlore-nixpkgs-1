From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulk_extractor: init at 2.0.6
Date: Sun, 21 Jan 2024 23:13:06 +0000
Message-ID: <277945.rc1461201371@nixpkgs.nixlore.dev>
In-Reply-To: <277945.patch.01d482f26acd@nixpkgs.nixlore.dev>
References: <277945@nixpkgs.nixlore.dev> <277945.patch.01d482f26acd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277945#discussion_r1461201371
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bulk_extractor/package.nix b/pkgs/by-name/bu/bulk_extractor/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-LNdRN4pEA0rVEyKiBKGJgTKA4veVvsuP3ufiolHTk/s=";
> +    fetchSubmodules = true;
> +  };
> +
> +  enableParallelBuilding = true;
> +  nativeBuildInputs = [ autoreconfHook ];
> +  buildInputs = [ exiv2 flex libewf libxml2 openssl tre zlib ];

nit: this would make the code more diff friendly.

```suggestion
  buildInputs = [
    exiv2
    flex
    libewf
    libxml2
    openssl
    tre
    zlib
  ];
```
