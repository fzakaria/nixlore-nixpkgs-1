From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainbowcrack: init at 1.8
Date: Fri, 23 Feb 2024 09:28:50 +0000
Message-ID: <288895.rc1500405250@nixpkgs.nixlore.dev>
In-Reply-To: <288895.patch.b1f384c6f7b1@nixpkgs.nixlore.dev>
References: <288895@nixpkgs.nixlore.dev> <288895.patch.b1f384c6f7b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288895#discussion_r1500405250
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainbowcrack/package.nix b/pkgs/by-name/ra/rainbowcrack/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildInputs = [ alglib ];
> +
> +  installPhase = ''
> +    runHook preinstall
> +    mkdir -p $out/{bin,usr/share/rainbowcrack}
> +    cp -R *.txt rt* rcrack $out/usr/share/rainbowcrack
> +    cp -R rt* rcrack $out/bin
> +    chmod +x $out/bin/r*

```suggestion
    chmod +x $out/bin/*
```
