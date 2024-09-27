From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Cups browsed 2.x
Date: Fri, 27 Sep 2024 10:01:01 +0000
Message-ID: <338374.rc1778363167@nixpkgs.nixlore.dev>
In-Reply-To: <338374.patch.00002c5d7393@nixpkgs.nixlore.dev>
References: <338374@nixpkgs.nixlore.dev> <338374.patch.00002c5d7393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338374#discussion_r1778363167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libppd/package.nix b/pkgs/by-name/li/libppd/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    ./libppd-zlib.patch
> +  ];
> +
> +  configureFlags = [
> +    "--with-mutool-path=${lib.getBin mupdf}/bin/mutool"
> +    "--with-pdftops=pdftops"
> +    "--with-pdftops-path=${lib.getBin poppler_utils}/bin/pdftops"
> +    "--with-gs-path=${lib.getBin ghostscript}/bin/gs"

```suggestion
    "--with-gs-path=${lib.getExe ghostscript}"
```
