From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displayplacer: init at 1.4.0
Date: Tue, 10 Jun 2025 18:23:15 +0000
Message-ID: <375601.rc2138530310@nixpkgs.nixlore.dev>
In-Reply-To: <375601.patch.e39bdd259885@nixpkgs.nixlore.dev>
References: <375601@nixpkgs.nixlore.dev> <375601.patch.e39bdd259885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375601#discussion_r2138530310
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/displayplacer/package.nix b/pkgs/by-name/di/displayplacer/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp src/displayplacer $out/bin/

```suggestion
    install -D755 src/displayplacer -t $out/bin/
```
