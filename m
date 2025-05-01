From: "SmolPatches" <SmolPatches@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new package: Sui mainnet 1.46.3 to close #303467
Date: Thu, 01 May 2025 18:09:17 +0000
Message-ID: <400417.rc2070601715@nixpkgs.nixlore.dev>
In-Reply-To: <400417.rc2065023614@nixpkgs.nixlore.dev>
References: <400417@nixpkgs.nixlore.dev> <400417.rc2065023614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400417#discussion_r2070601715
X-GitHub-Login: SmolPatches
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sui/package.nix b/pkgs/by-name/su/sui/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      };
> +      sourceRoot = ".";
> +      nativeBuildInputs = [ autoPatchelfHook ];
> +      buildInputs = [ gccForLibs.lib ];
> +      installPhase = ''
> +        runHook preInstall
> +        mkdir -p $out/bin
> +        install -m 755 sui* move-analyzer $out/bin

I looked at the source code for installBin its a neat function but in this case I think it  becomes necessary for more complicated builds.
Its ultimately just a helper function, but this build is so simple I dont think it requires adding `installShellFiles` as a nativeBuildInput.
It does some dynamic checking and looping but all of that is extra in this case.
