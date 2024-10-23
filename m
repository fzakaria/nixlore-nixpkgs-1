From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-import-id: refactor and move to pkgs/by-name
Date: Wed, 23 Oct 2024 06:53:03 +0000
Message-ID: <350322.rc1811989826@nixpkgs.nixlore.dev>
In-Reply-To: <350322.rc1810634108@nixpkgs.nixlore.dev>
References: <350322@nixpkgs.nixlore.dev> <350322.rc1810634108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350322#discussion_r1811989826
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ssh-import-id/package.nix b/pkgs/by-name/ss/ssh-import-id/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  extraHandlers ? [ ],
> +  fetchgit,
> +  installShellFiles,
> +  makeWrapper,
> +  python3,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {

> This shouldn use python3.pkgs

I guess that the slicing issue is back as the manual indeed says to use `python3Packages`. Fixed.

> Also is buildPythonApplication right? Why not buildPythonPackage?

`buildPythonPackage` is for Python module. This is an application which is not imported by other modules.
