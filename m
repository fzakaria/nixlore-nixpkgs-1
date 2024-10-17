From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn: init at 2.6.3
Date: Thu, 17 Oct 2024 00:34:12 +0000
Message-ID: <344306.rc1803959406@nixpkgs.nixlore.dev>
In-Reply-To: <344306.patch.8cef20fcdd4b@nixpkgs.nixlore.dev>
References: <344306@nixpkgs.nixlore.dev> <344306.patch.8cef20fcdd4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344306#discussion_r1803959406
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flash-attn/default.nix b/pkgs/development/python-modules/flash-attn/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +let
> +  cutlass = fetchFromGitHub {
> +    owner = "NVIDIA";
> +    repo = "cutlass";
> +    rev = "refs/tags/v3.5.0";
> +    sha256 = "sha256-D/s7eYsa5l/mfx73tE4mnFcTQdYqGmXa9d9TCryw4e4=";
> +  };

```
❯ ag cutlass
pkgs/development/libraries/onnxruntime/update-re2.patch
43: cutlass;https://github.com/NVIDIA/cutlass/archive/refs/tags/v3.1.0.zip;757f90a795034a89d4f48a79d1f009f7a04c8dee

pkgs/development/libraries/onnxruntime/default.nix
83:   cutlass = fetchFromGitHub {
85:    repo = "cutlass";
205:    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CUTLASS" "${cutlass}")

pkgs/development/python-modules/vllm/default.nix
51:  cutlass = fetchFromGitHub {
53:    repo = "cutlass";
156:  cmakeFlags = [ (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CUTLASS" "${lib.getDev cutlass}") ];
```

It's maybe time we moved it to `cudaPackages`...
