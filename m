From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Mon, 03 Mar 2025 17:27:13 +0000
Message-ID: <367695.rc1977903488@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.5b32ae9ab706@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.5b32ae9ab706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1977903488
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
> @@ -92,8 +92,9 @@ buildPythonPackage rec {
>        # set the environment variable, CC, which conflicts with standard environment
>        "test_patch_environment_key_exists"
>      ]
> -    ++ lib.optionals (pythonAtLeast "3.13") [
> +    ++ lib.optionals ((pythonAtLeast "3.13") || (torch.rocmSupport or false)) [

The `or false` looks like a leftover?
