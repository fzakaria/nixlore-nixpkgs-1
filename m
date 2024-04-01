From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper-cpp: use pkgs.autoAddDriverRunpath
Date: Mon, 01 Apr 2024 16:51:22 +0000
Message-ID: <300288.rc1546586884@nixpkgs.nixlore.dev>
In-Reply-To: <300288.rc1545794433@nixpkgs.nixlore.dev>
References: <300288@nixpkgs.nixlore.dev> <300288.rc1545794433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300288#discussion_r1546586884
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/openai-whisper-cpp/default.nix b/pkgs/tools/audio/openai-whisper-cpp/default.nix
> @@ -42,9 +43,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>        which
>        makeWrapper
> -    ] ++ lib.optionals cudaSupport ( with cudaPackages ;[
> +    ] ++ lib.optionals cudaSupport ((with cudaPackages ;[
>        cuda_nvcc
> -
> +    ]) ++ [

removed the with syntax
