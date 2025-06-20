From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Fri, 20 Jun 2025 10:24:54 +0000
Message-ID: <417811.rc2158608982@nixpkgs.nixlore.dev>
In-Reply-To: <417811.patch.2414fefb794f@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev> <417811.patch.2414fefb794f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#discussion_r2158608982
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
> @@ -271,5 +269,8 @@ buildPythonPackage rec {
>        sarahec
>      ];
>      mainProgram = "chroma";
> +    # Broken on aarch64-linux due to onnxruntime issue:
> +    # https://github.com/microsoft/onnxruntime/issues/10038
> +    broken = with stdenv.hostPlatform; isAarch && isLinux;

Should this also be done in onnxruntime?

See my edit to https://github.com/NixOS/nixpkgs/pull/417811#issuecomment-2990611603:

> It looks like the onnxruntime may also be masking issues, as it will _usually_ have it's check phase disabled on aarch64-linux: [...]
> 
> I suspect it should also be marked broken on aarch64-linux, but I don't want this PR's scope to grow too much.
