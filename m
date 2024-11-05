From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] contour: 0.4.3.6442 -> 0.5.1.7247
Date: Tue, 05 Nov 2024 12:31:03 +0000
Message-ID: <353255.rc1829272538@nixpkgs.nixlore.dev>
In-Reply-To: <353255.patch.b1fa370d51ae@nixpkgs.nixlore.dev>
References: <353255@nixpkgs.nixlore.dev> <353255.patch.b1fa370d51ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353255#discussion_r1829272538
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glaze/package.nix b/pkgs/by-name/gl/glaze/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "stephenberry";
> +    repo = "glaze";
> +    rev = "v${final.version}";
> +    hash = "sha256-zaGKYEnYTyAhtP0Hywxp8Y33wvjB1RkEoOGF41CaVnY";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  cmakeFlags = [ "-Dglaze_ENABLE_AVX2=${if avx2 then "ON" else "OFF"}" ];

```suggestion
  cmakeFlags = [ (lib.cmakeBool "glaze_ENABLE_AVX2" enableAvx2) ];
```
