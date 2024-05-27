From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epy: init at 2023.6.11
Date: Mon, 27 May 2024 08:19:35 +0000
Message-ID: <291516.rc1615665858@nixpkgs.nixlore.dev>
In-Reply-To: <291516.rc1582378977@nixpkgs.nixlore.dev>
References: <291516@nixpkgs.nixlore.dev> <291516.rc1582378977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291516#discussion_r1615665858
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epy/package.nix b/pkgs/by-name/ep/epy/package.nix
> @@ -0,0 +1,23 @@
> +{ lib, python3Packages, fetchPypi }:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "epy";
> +  version = "2023.6.11";

currently the default in `buildPythonApplication` is `format = "setuptools";`, which we're trying to move away from since the python ecosystem is moving towards PEP621. `pyproject = true;` is a simpler different way of writing `format = "pyproject";`, and will become the default once we remove `format = "setuptools"`.
