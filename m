From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.vllm: 0.5.3.post1 -> 0.6.0
Date: Sat, 07 Sep 2024 17:09:41 +0000
Message-ID: <340321.rc1748711227@nixpkgs.nixlore.dev>
In-Reply-To: <340321.patch.fef104054086@nixpkgs.nixlore.dev>
References: <340321@nixpkgs.nixlore.dev> <340321.patch.fef104054086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340321#discussion_r1748711227
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -150,23 +183,36 @@ buildPythonPackage rec {
>      ++ lib.optionals cudaSupport [
>        cupy
>        pynvml
> +      torchWithCuda

Using torchWithCuda/torchWithRocm directly in derivations doesn't work well.

At least it will be two torches in dependency tree - one is normal torch added to vllm-flash-attn, and second is this one.

It would be better for user to just have rocmSupport/cudaSupport enabled globally in nixpkgs config (`nixpkgs.config.cudaSupport = true;` in nixos / `import nixpkgs {config.cudaSupport = true;}` in flakes)
