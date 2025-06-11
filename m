From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capa: init 9.2.1
Date: Wed, 11 Jun 2025 21:58:23 +0000
Message-ID: <411848.rc2141180160@nixpkgs.nixlore.dev>
In-Reply-To: <411848.patch.23af6ff78b96@nixpkgs.nixlore.dev>
References: <411848@nixpkgs.nixlore.dev> <411848.patch.23af6ff78b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411848#discussion_r2141180160
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/capa/package.nix b/pkgs/by-name/ca/capa/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +        testBin = buildGoModule {
> +          name = "hello-world";
> +          vendorHash = null;
> +          src = ./tests;
> +          phases = [ "buildPhase" ];
> +          buildPhase = ''
> +            mkdir -p $out/bin
> +            GOOS=windows GOARCH=amd64 HOME=/tmp/build go build -o $out/bin/hello-world.exe $src/hello-world.go

You can use `writableTmpDirAsHome` to avoid setting HOME manually
