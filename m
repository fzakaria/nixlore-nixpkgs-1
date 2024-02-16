From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Fri, 16 Feb 2024 01:56:49 +0000
Message-ID: <289108.rc1491874058@nixpkgs.nixlore.dev>
In-Reply-To: <289108.patch.30a7446a159f@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev> <289108.patch.30a7446a159f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#discussion_r1491874058
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
> @@ -1,50 +1,167 @@
> [...]
> +      repo = "ollama";
> +      rev = "v${version}";
> +      hash = "sha256-GwZA1QUH8I8m2bGToIcMMaB5MBnioQP4+n1SauUJYP8=";
> +      fetchSubmodules = true;
> +    };
> +    vendorHash = "sha256-wXRbfnkbeXPTOalm7SFLvHQ9j46S/yLNbFy+OWNSamQ=";
> +
> +    nativeBuildInputs =

```suggestion
    nativeBuildInputs =
      [ cmake ]
      ++ (lib.optional gpuIsEnabled makeWrapper);

    buildInputs = lib.optionals stdenv.isDarwin [
      Accelerate
      Metal
      MetalKit
      MetalPerformanceShaders
    ];
```
