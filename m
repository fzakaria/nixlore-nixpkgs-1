From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Extended frigate
Date: Tue, 06 Aug 2024 11:23:49 +0000
Message-ID: <332689.rc1705368410@nixpkgs.nixlore.dev>
In-Reply-To: <332689.patch.6f40e922ee86@nixpkgs.nixlore.dev>
References: <332689@nixpkgs.nixlore.dev> <332689.patch.6f40e922ee86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332689#discussion_r1705368410
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/frigate/default.nix b/pkgs/applications/video/frigate/default.nix
> @@ -85,31 +93,35 @@ python.pkgs.buildPythonApplication rec {
> [...]
> +      --replace-warn "/cpu_model.tflite" "${tflite_cpu_model}" \
> +      --replace-warn "/edgetpu_model.tflite" "${tflite_edgetpu_model}"
>  
>      substituteInPlace frigate/test/test_config.py \
> -      --replace "(MODEL_CACHE_DIR" "('/build/model_cache'" \
> -      --replace "/config/model_cache" "/build/model_cache"
> +      --replace-warn "(MODEL_CACHE_DIR" "('/build/model_cache'" \
> +      --replace-warn "/config/model_cache" "/build/model_cache"

```diff
- --replace-warn
+ --replace-error
```
Warnings wouldn't prevent automatic package updates from breaking Frigate's functionality in unexpected ways.
