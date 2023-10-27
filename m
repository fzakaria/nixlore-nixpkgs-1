From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Fri, 27 Oct 2023 21:08:45 +0000
Message-ID: <263048.rc1375047139@nixpkgs.nixlore.dev>
In-Reply-To: <263048.patch.b5dce72180fe@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.patch.b5dce72180fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1375047139
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -57,6 +58,8 @@ buildPythonPackage rec {
>      #   url = "https://github.com/openai/triton/commit/fc7c0b0e437a191e421faa61494b2ff4870850f1.patch";
>      #   hash = "sha256-f0shIqHJkVvuil2Yku7vuqWFn7VCRKFSFjYRlwx25ig=";
>      # })
> +  ] ++ lib.optionals (!cudaSupport) [
> +    ./0000-dont-download-ptxas.patch

Btw https://github.com/openai/triton/commit/cde42e62215cdb03dd150ac6cf0ace9a38605c1b got merged but the patch probably won't apply at the current version, so maybe we handle this in later PRs
