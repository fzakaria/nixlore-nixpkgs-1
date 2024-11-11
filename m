From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebview: build fix for tests
Date: Mon, 11 Nov 2024 06:22:48 +0000
Message-ID: <353833.rc1836014143@nixpkgs.nixlore.dev>
In-Reply-To: <353833.rc1835835370@nixpkgs.nixlore.dev>
References: <353833@nixpkgs.nixlore.dev> <353833.rc1835835370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353833#discussion_r1836014143
X-GitHub-Login: benaryorg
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

I already had [the upstream issue](https://github.com/r0x0r/pywebview/issues/1525) opened to figure out why the *run.sh* is structured the way it is, and I only just got a response that I'll have to ponder for a bit.
Considering that the tests most likely do actual graphical things (otherwise the *xvfb-run* wouldn't be needed) I wouldn't get my hopes up about parallel execution.

It is on my todo list.
