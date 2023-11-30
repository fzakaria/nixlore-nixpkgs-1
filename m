From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kew: 1.5.2 -> 1.8.1
Date: Thu, 30 Nov 2023 15:50:00 +0000
Message-ID: <269001.rc1410873614@nixpkgs.nixlore.dev>
In-Reply-To: <269001.patch.7251522752e2@nixpkgs.nixlore.dev>
References: <269001@nixpkgs.nixlore.dev> <269001.patch.7251522752e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269001#discussion_r1410873614
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kew/package.nix b/pkgs/by-name/ke/kew/package.nix
> @@ -1,28 +1,32 @@
> [...]
>      rev = "v${version}";
> -    hash = "sha256-Om7v8eTlYxXQYf1MG+L0I5ICQ2LS7onouhPGosuK8NM=";
> +    hash = "sha256-WdWeC9Bx7gI55pDtpORVAeld8QWo6BMzxQ/bliSAFII=";
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ ffmpeg freeimage fftwFloat chafa glib ];
> +  buildInputs = [ ffmpeg freeimage libvorbis opusfile.dev libopus.dev fftwFloat chafa glib ];

That's not necessary, it does not reduce the final derivation size. Please stick to the common Nixpkgs conventions: suboutputs are rarely used.

```suggestion
  buildInputs = [ ffmpeg freeimage libvorbis opusfile libopus fftwFloat chafa glib ];
```
