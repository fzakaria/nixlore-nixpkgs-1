From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sipvicious: refactor
Date: Wed, 27 Mar 2024 13:15:02 +0000
Message-ID: <299467.rc1541086820@nixpkgs.nixlore.dev>
In-Reply-To: <299467.rc1540942941@nixpkgs.nixlore.dev>
References: <299467@nixpkgs.nixlore.dev> <299467.rc1540942941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299467#discussion_r1541086820
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sipvicious/default.nix b/pkgs/tools/security/sipvicious/default.nix
> @@ -1,26 +1,46 @@
> [...]
> -, buildPythonApplication
>  , fetchFromGitHub
> +, installShellFiles
> +, python3
>  }:
>  
> -buildPythonApplication rec {
> +python3.pkgs.buildPythonApplication rec {

Using `python3.pkgs` allows to override dependencies. Also, in the long run it will help to get of `python3Packages.callPackage` in `all-packages.nix`. Could maybe become a requirement for the automatic transition to `by-name` which will happen at some time in the future..
