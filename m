From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lz4json: init at 2-unstable-2019-12-29
Date: Sat, 09 Nov 2024 21:40:07 +0000
Message-ID: <327009.rc1835531466@nixpkgs.nixlore.dev>
In-Reply-To: <327009.patch.126435079083@nixpkgs.nixlore.dev>
References: <327009@nixpkgs.nixlore.dev> <327009.patch.126435079083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327009#discussion_r1835531466
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lz/lz4json/package.nix b/pkgs/by-name/lz/lz4json/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    mkdir -p $out/bin
> +    install -D lz4jsoncat $out/bin/lz4jsoncat
> +  '';
> +
> +  meta = {
> +    description = "LZ4 JSON compressor for Mozilla proprietary format";
> +    homepage = "https://github.com/andikleen/lz4json";
> +    license = lib.licenses.unfree;

```suggestion
    license = lib.licenses.bsd2;
```
Compare https://github.com/andikleen/lz4json/blob/master/lz4jsoncat.c#L7-L16 and https://spdx.org/licenses/BSD-2-Clause.html
