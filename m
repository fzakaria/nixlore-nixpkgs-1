From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screenconfig: init at 0.1.0
Date: Fri, 06 Dec 2024 07:54:21 +0000
Message-ID: <334104.rc1872747193@nixpkgs.nixlore.dev>
In-Reply-To: <334104.rc1823046948@nixpkgs.nixlore.dev>
References: <334104@nixpkgs.nixlore.dev> <334104.rc1823046948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334104#discussion_r1872747193
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/screenconfig/package.nix b/pkgs/by-name/sc/screenconfig/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  python3,
> +  fetchFromGitHub,
> +  xrandr,
> +  srandrd,
> +  feh,
> +}:
> +
> +python3.pkgs.buildPythonPackage rec {

Still a problem — `buildPythonPackage` should only be used if a package is in the Python package set under `pkgs/development/python-module`, and `buildPythonApplication` should be used otherwise
