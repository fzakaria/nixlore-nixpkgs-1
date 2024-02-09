From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frogmouth: use same xdg package as upstream
Date: Fri, 09 Feb 2024 00:55:04 +0000
Message-ID: <281901.rc1483748584@nixpkgs.nixlore.dev>
In-Reply-To: <281901.patch.386faef6e6d9@nixpkgs.nixlore.dev>
References: <281901@nixpkgs.nixlore.dev> <281901.patch.386faef6e6d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281901#discussion_r1483748584
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/frogmouth/default.nix b/pkgs/tools/text/frogmouth/default.nix
> @@ -20,6 +20,7 @@ python3.pkgs.buildPythonApplication rec {
>    # See <https://github.com/Textualize/frogmouth/pull/59>. So this is a minimal fix.
>    postUnpack = ''
>      sed -i -e "s,from xdg import,from xdg_base_dirs import," $sourceRoot/frogmouth/data/{config,data_directory}.py
> +    sed -i -e 's,\bxdg\b,xdg-base-dirs,g' $sourceRoot/pyproject.toml

this could be handled by using pythonRemoveDeps
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonrelaxdepshook-using-pythonrelaxdepshook
