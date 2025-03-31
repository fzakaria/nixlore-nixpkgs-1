From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.torch: build torch.distributed on darwin
Date: Mon, 31 Mar 2025 20:55:30 +0000
Message-ID: <393885.rc2021753345@nixpkgs.nixlore.dev>
In-Reply-To: <393885.patch.5cf6dda897ac@nixpkgs.nixlore.dev>
References: <393885@nixpkgs.nixlore.dev> <393885.patch.5cf6dda897ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393885#discussion_r2021753345
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/finetuning-scheduler/default.nix b/pkgs/development/python-modules/finetuning-scheduler/default.nix
> @@ -29,6 +30,13 @@ buildPythonPackage rec {
>      hash = "sha256-neeSATQwAaYN1QGBUXphqqJp9lP3HG2OH4aLdt1cOho=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/speediedan/finetuning-scheduler/commit/78e6e225f353d1ba95db05d7fc6ff541859ed6a2.patch?full_index=1";
> +      hash = "sha256-Um7Tsps+LzOD8nBY5h+Eq6nsfgefUeff2eK8b+doWfc=";
> +    })

i guess no need to complicate stuff - is the fetchpatch2 really needed?

```suggestion
    (fetchpatch {
      url = "https://github.com/speediedan/finetuning-scheduler/commit/78e6e225f353d1ba95db05d7fc6ff541859ed6a2.patch";
      hash = "sha256-Um7Tsps+LzOD8nBY5h+Eq6nsfgefUeff2eK8b+doWfc=";
    })
```
