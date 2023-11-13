From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passt: init at 2023_11_10
Date: Mon, 13 Nov 2023 20:52:37 +0000
Message-ID: <265409.rc1391691968@nixpkgs.nixlore.dev>
In-Reply-To: <265409.patch.485624152819@nixpkgs.nixlore.dev>
References: <265409@nixpkgs.nixlore.dev> <265409.patch.485624152819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265409#discussion_r1391691968
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passt/package.nix b/pkgs/by-name/pa/passt/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [];
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share/man/man1
> +    cp passt pasta qrap $out/bin/
> +    cp passt.1 pasta.1 qrap.1 $out/share/man/man1/
> +  '' + (lib.optionalString (stdenv.targetPlatform == "x86_64") ''

```suggestion
  '' + (lib.optionalString stdenv.hostPlatform.avx2Support ''
```
The "host platform" is the platform where the program will run. The targetPlatform isn't relevant for most packages ([docs](https://ryantm.github.io/nixpkgs/stdenv/cross-compilation/#ssec-cross-platform-parameters))
