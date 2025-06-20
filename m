From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Fri, 20 Jun 2025 16:08:12 +0000
Message-ID: <417811.rc2159314535@nixpkgs.nixlore.dev>
In-Reply-To: <417811.rc2159272461@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev> <417811.rc2159272461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#discussion_r2159314535
X-GitHub-Login: MattSturgeon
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

That's incorrect.

`buildPlatform` is the platform that we're building on; i.e. where the build script is running. `hostPlatform` is the platform that we're building for; i.e. where users will install/run the package.

You're right, you _can_ detect cross-comp by checking if they are equal (using `lib.systems.equals buildPlatform hostPlatform` [^1] [^2]), but that's not its only use.

You should always think about whether you actually care about the build platform of the host platform.

[^1]: Most of the time you actually want to check `buildPlatform.canExecute hostPlatform` instead of checking equality 
[^2]: A lot of legacy code uses `==` and `!=` to compare platforms, but this is a bad idea, and will likely get deprecated.
