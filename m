From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Fri, 20 Jun 2025 15:39:22 +0000
Message-ID: <417811.rc2159272461@nixpkgs.nixlore.dev>
In-Reply-To: <417811.patch.2414fefb794f@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev> <417811.patch.2414fefb794f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#discussion_r2159272461
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
> @@ -171,10 +171,10 @@ buildPythonPackage rec {
> [...]
>    # Disable on aarch64-linux due to broken onnxruntime
>    # https://github.com/microsoft/onnxruntime/issues/10038
> -  pythonImportsCheck = lib.optionals (stdenv.hostPlatform.system != "aarch64-linux") [ "chromadb" ];
> +  pythonImportsCheck = lib.optionals doCheck [ "chromadb" ];
>  
>    # Test collection breaks on aarch64-linux
> -  doCheck = stdenv.hostPlatform.system != "aarch64-linux";
> +  doCheck = with stdenv.buildPlatform; !(isAarch && isLinux);

```suggestion
  doCheck = with stdenv.hostPlatform; !(isAarch && isLinux);
```

`buildPlatform` is only used to detect if we're cross-compiling.
