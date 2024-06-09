From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u-config: init at 0.33.1
Date: Sun, 09 Jun 2024 13:13:15 +0000
Message-ID: <318459.rc1632293481@nixpkgs.nixlore.dev>
In-Reply-To: <318459.patch.81bc42c9b801@nixpkgs.nixlore.dev>
References: <318459@nixpkgs.nixlore.dev> <318459.patch.81bc42c9b801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318459#discussion_r1632293481
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u-/u-config/package.nix b/pkgs/by-name/u-/u-config/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    runHook preBuild
> +    make pkg-config
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm 755 pkg-config $out/bin/pkg-config

```suggestion
    install -Dm755 pkg-config -t $out/bin
```
