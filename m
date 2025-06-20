From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Fri, 20 Jun 2025 20:23:20 +0000
Message-ID: <417811.rc2159618561@nixpkgs.nixlore.dev>
In-Reply-To: <417811.rc2159272461@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev> <417811.rc2159272461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#discussion_r2159618561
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

_Specifically_ for `doCheck`, the distinction shouldn't matter; IIRC the check phase only runs when `buildPlatform.canExecute hostPlatform`. That's because it wouldn't make sense to test host exes on the build platform, if it can't execute them.

Although I could be misremembering, and it still feels like good practice to use the "correct" platform for the intention regardless.
