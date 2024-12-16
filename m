From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoenv: init at 0-unstable-2024-10-16
Date: Mon, 16 Dec 2024 05:52:55 +0000
Message-ID: <349058.rc1886213969@nixpkgs.nixlore.dev>
In-Reply-To: <349058.patch.20cf89b1dfc7@nixpkgs.nixlore.dev>
References: <349058@nixpkgs.nixlore.dev> <349058.patch.20cf89b1dfc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349058#discussion_r1886213969
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoenv/package.nix b/pkgs/by-name/au/autoenv/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/share
> +    cp -R $src $out/share/autoenv
> +    chmod +x $out/share/autoenv
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    mkdir -p $out/share
    cp -R $src $out/share/autoenv
    chmod +x $out/share/autoenv
    runHook postInstall
  '';
```
