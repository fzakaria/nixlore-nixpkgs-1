From: "HyunggyuJang" <HyunggyuJang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pngpaste: refactor package.nix and hardcode repo.
Date: Sun, 15 Jun 2025 03:13:38 +0000
Message-ID: <414766.rc2147410194@nixpkgs.nixlore.dev>
In-Reply-To: <414766.rc2134030033@nixpkgs.nixlore.dev>
References: <414766@nixpkgs.nixlore.dev> <414766.rc2134030033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414766#discussion_r2147410194
X-GitHub-Login: HyunggyuJang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pngpaste/package.nix b/pkgs/by-name/pn/pngpaste/package.nix
> @@ -4,22 +4,22 @@
> [...]
> +    tag = finalAttrs.version;
>      sha256 = "uvajxSelk1Wfd5is5kmT2fzDShlufBgC0PDCeabEOSE=";
>    };
>  
>    installPhase = ''
> +    runHook preInstall
>      mkdir -p $out/bin
>      cp pngpaste $out/bin

Need 
```diff
-install -Dm555 pngpaste $out/bin
+install -Dm555 pngpaste -t $out/bin
```
instead
