From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Tue, 18 Mar 2025 18:12:11 +0000
Message-ID: <367695.rc2001701349@nixpkgs.nixlore.dev>
In-Reply-To: <367695.rc1977903488@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.rc1977903488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r2001701349
X-GitHub-Login: LunNova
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

iirc removing it results in an eval fail in CI on something due to the attr being missing on torch
