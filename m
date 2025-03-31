From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.torch: build torch.distributed on darwin
Date: Mon, 31 Mar 2025 20:53:29 +0000
Message-ID: <393885.rc2021751073@nixpkgs.nixlore.dev>
In-Reply-To: <393885.patch.b01a28912e28@nixpkgs.nixlore.dev>
References: <393885@nixpkgs.nixlore.dev> <393885.patch.b01a28912e28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393885#discussion_r2021751073
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
> @@ -43,6 +44,14 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  patches = [
> +    # Fix tests on darwin: https://github.com/huggingface/accelerate/pull/3464
> +    (fetchpatch2 {
> +      url = "https://github.com/huggingface/accelerate/pull/3464/commits/1c603ae38757947a5a4776addf700400b6308982.patch?full_index=1";
> +      hash = "sha256-APcNc+rXbq7GGltxESqRacZ+sN/TxYdnPhNvx8NQnd4=";
> +    })

i guess no need to complicate stuff - is the fetchpatch2 really needed?
```suggestion
    (fetchpatch {
      url = "https://github.com/huggingface/accelerate/commit/1c603ae38757947a5a4776addf700400b6308982.patch";
      hash = "sha256-APcNc+rXbq7GGltxESqRacZ+sN/TxYdnPhNvx8NQnd4=";
    })
```
