From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Fri, 10 Nov 2023 13:05:43 +0000
Message-ID: <263048.rc1389370088@nixpkgs.nixlore.dev>
In-Reply-To: <263048.patch.29501a614d45@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.patch.29501a614d45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1389370088
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skrl/default.nix b/pkgs/development/python-modules/skrl/default.nix
> @@ -1,23 +1,21 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "skrl";
>    version = "1.0.0";
> -  format = "setuptools";
> -
> +  pyproject = true;

`build-system` is implictly `setuptools`, please add it explicitly to `nativeBuildInputs`.
