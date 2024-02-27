From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: added initial linux support
Date: Tue, 27 Feb 2024 20:48:53 +0000
Message-ID: <290731.rc1504966263@nixpkgs.nixlore.dev>
In-Reply-To: <290731.patch.046ea1a290d2@nixpkgs.nixlore.dev>
References: <290731@nixpkgs.nixlore.dev> <290731.patch.046ea1a290d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290731#discussion_r1504966263
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
> @@ -1,12 +1,78 @@
> [...]
> +
> +    mkdir $out
> +    mv * $out/
> +    mv  $out/usr/* $out/
> +    rm -r $out/usr
> +
> +    substituteInPlace $out/bin/warp-terminal \
> +      --replace-fail /opt/ $out/opt/

```suggestion
    cp -r opt usr/* $out
```
