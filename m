From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebview: build fix for tests
Date: Mon, 11 Nov 2024 00:40:46 +0000
Message-ID: <353833.rc1835835370@nixpkgs.nixlore.dev>
In-Reply-To: <353833.patch.bdfa0f011297@nixpkgs.nixlore.dev>
References: <353833@nixpkgs.nixlore.dev> <353833.patch.bdfa0f011297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353833#discussion_r1835835370
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywebview/default.nix b/pkgs/development/python-modules/pywebview/default.nix
> @@ -50,21 +50,17 @@ buildPythonPackage rec {
> [...]
>  
>    checkPhase = ''
> -    # Cannot create directory /homeless-shelter/.... Error: FILE_ERROR_ACCESS_DENIED
> -    export HOME=$TMPDIR
> -    # QStandardPaths: XDG_RUNTIME_DIR not set
> -    export XDG_RUNTIME_DIR=$HOME/xdg-runtime-dir
> +    # a Qt wrapper is required to run the Qt backend
> +    # since the upstream script does not have a way to disable tests individually pytest is used directly instead

It'd be great if you made upstream aware of this so that they can both fix the tests and provide a mechanism for disabling individual tests. Please link the issue if you do.
