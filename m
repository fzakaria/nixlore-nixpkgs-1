From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaction: init at 1.3.0
Date: Sat, 10 Feb 2024 12:45:22 +0000
Message-ID: <272264.rc1485095724@nixpkgs.nixlore.dev>
In-Reply-To: <272264.patch.9b09677d3e72@nixpkgs.nixlore.dev>
References: <272264@nixpkgs.nixlore.dev> <272264.patch.9b09677d3e72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272264#discussion_r1485095724
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reaction/package.nix b/pkgs/by-name/re/reaction/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  ip46tables = stdenv.mkDerivation {
> +    inherit version src;
> +    pname = "ip46tables";
> +    buildPhase = ''
> +      gcc ip46tables.d/ip46tables.c -o ip46tables
> +    '';

Could this derivation be inlined into the `buildGoModule` derivation in  `postBuild` and `postInstall`? 

If not
```suggestion
    buildPhase = ''
      runHook preBuild
      gcc ip46tables.d/ip46tables.c -o ip46tables
      runHook postBuild
    '';
```
and the same for `installPhase`
