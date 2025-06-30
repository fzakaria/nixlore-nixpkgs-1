From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jib-cli: init at 0.13.0
Date: Mon, 30 Jun 2025 09:55:17 +0000
Message-ID: <421200.rc2174689541@nixpkgs.nixlore.dev>
In-Reply-To: <421200.r2970597594@nixpkgs.nixlore.dev>
References: <421200@nixpkgs.nixlore.dev> <421200.r2970597594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421200#discussion_r2174689541
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/jib-cli/default.nix b/pkgs/build-support/jib-cli/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    
> +        mkdir -p $out/bin
> +        unzip $src
> +        chmod +x jib-0.13.0/bin/jib
> +        mv jib-0.13.0/bin/jib $out/bin/

If you insist on this kinda build, consider a shorter script:
```suggestion
        install -m755 -t $out/bin bin/jib
```
`unzip` has already unpacked your source, you are already inside it
