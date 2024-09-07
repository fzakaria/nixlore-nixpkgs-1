From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.vllm: 0.5.3.post1 -> 0.6.0
Date: Sat, 07 Sep 2024 20:58:44 +0000
Message-ID: <340321.rc1748959561@nixpkgs.nixlore.dev>
In-Reply-To: <340321.rc1748715422@nixpkgs.nixlore.dev>
References: <340321@nixpkgs.nixlore.dev> <340321.rc1748715422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340321#discussion_r1748959561
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -52,22 +72,23 @@ let
> [...]
>    pyproject = true;
>  
>    stdenv = if cudaSupport then cudaPackages.backendStdenv else args.stdenv;
>  
>    src = fetchFromGitHub {
>      owner = "vllm-project";
> -    repo = pname;
> +    repo = "vllm";

The use of `pname` in `fetchFromGitHub` is discouraged because it could lead to silently introducing error.
I have taken the habit to correct those things when I come accross them/
