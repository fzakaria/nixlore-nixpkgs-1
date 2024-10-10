From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.faiss: skip broken distutils branch on aarch64-linux
Date: Thu, 10 Oct 2024 13:31:33 +0000
Message-ID: <347735.rc1795438459@nixpkgs.nixlore.dev>
In-Reply-To: <347735.patch.44d92674c600@nixpkgs.nixlore.dev>
References: <347735@nixpkgs.nixlore.dev> <347735.patch.44d92674c600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347735#discussion_r1795438459
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/faiss/default.nix b/pkgs/development/python-modules/faiss/default.nix
> @@ -50,6 +50,15 @@ buildPythonPackage {
> [...]
> +    (
> +      m:
> +      m
> +      // {
> +        description = "Bindings for faiss, the similarity search library";
> +        # Attempts at importing deprecated and removed `numpy.distutils.cpuinfo` to check for SVE support
> +        # https://github.com/facebookresearch/faiss/issues/3936
> +        broken = stdenv.hostPlatform.isLinux stdenv.hostPlatform.isAarch64 && pythonAtLeast "3.12";

Maybe `m.broken || ...`
