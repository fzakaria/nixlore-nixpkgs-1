From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfaktc: init at 0.23.5
Date: Sun, 29 Jun 2025 10:06:13 +0000
Message-ID: <420832.rc2173697199@nixpkgs.nixlore.dev>
In-Reply-To: <420832.patch.573183beccc0@nixpkgs.nixlore.dev>
References: <420832@nixpkgs.nixlore.dev> <420832.patch.573183beccc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420832#discussion_r2173697199
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfaktc/package.nix b/pkgs/by-name/mf/mfaktc/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +      Attention: You need to supply your own mfaktc.ini, which needs to be in the running directory.
> +    '';
> +    homepage = "https://github.com/primesearch/mfaktc";
> +    downloadPage = "https://github.com/primesearch/mfaktc/releases/tag/${finalAttrs.version}";
> +    maintainers = with maintainers; [ dstremur ];
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    description = "Trial Factoring program using CUDA for GIMPS";
    longDescription = ''
      CUDA Program for trial factoring Mersenne primes. Intented for use with GIMPS through autoprimenet.py.
      Attention: You need to supply your own mfaktc.ini, which needs to be in the running directory.
    '';
    homepage = "https://github.com/primesearch/mfaktc";
    downloadPage = "https://github.com/primesearch/mfaktc/releases/tag/${finalAttrs.version}";
    maintainers = with lib.maintainers; [ dstremur ];
    license = lib.licenses.gpl3Plus;
    platforms = lib.platforms.linux;
  };
```
