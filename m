From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngs: init at 0.2.16
Date: Fri, 01 Nov 2024 18:03:04 +0000
Message-ID: <345886.rc1826137723@nixpkgs.nixlore.dev>
In-Reply-To: <345886.patch.e39ded7a1a62@nixpkgs.nixlore.dev>
References: <345886@nixpkgs.nixlore.dev> <345886.patch.e39ded7a1a62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345886#discussion_r1826137723
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ng/ngs/package.nix b/pkgs/by-name/ng/ngs/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    pcre
> +    json_c
> +    boehmgc
> +  ];
> +
> +  patchPhase = ''
> +    substituteInPlace build-scripts/make-pcre-constants.sh build-scripts/make-syntax-auto.sh --replace-fail "/usr/bin/env bash" "${stdenv.shell}"
> +  '';

```suggestion
  postPatch = ''
    patchShebangs build-scripts
  '';
```
This fixes the build failure on Linux
