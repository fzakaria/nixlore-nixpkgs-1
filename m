From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdqsort: init at unstable-2021-03-14
Date: Wed, 25 Jun 2025 11:20:22 +0000
Message-ID: <417794.rc2166471217@nixpkgs.nixlore.dev>
In-Reply-To: <417794.patch.c4f7b48d2c55@nixpkgs.nixlore.dev>
References: <417794@nixpkgs.nixlore.dev> <417794.patch.c4f7b48d2c55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417794#discussion_r2166471217
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdqsort/package.nix b/pkgs/by-name/pd/pdqsort/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    rev = "b1ef26a55cdb60d236a5cb199c4234c704f46726";
> +    sha256 = "sha256-xn3Jjn/jxJBckpg1Tx3HHVAWYPVTFMiDFiYgB2WX7Sc=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/include
> +    cp -r *.h $out/include/
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p $out/include
    cp -r *.h $out/include/

    runHook postInstall
  '';
```
