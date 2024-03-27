From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sipvicious: refactor
Date: Wed, 27 Mar 2024 11:36:16 +0000
Message-ID: <299467.rc1540942941@nixpkgs.nixlore.dev>
In-Reply-To: <299467.patch.b4efe534c95d@nixpkgs.nixlore.dev>
References: <299467@nixpkgs.nixlore.dev> <299467.patch.b4efe534c95d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299467#discussion_r1540942941
X-GitHub-Login: AndersonTorres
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

What is the difference using `python3.pkgs` vs `python3Packages` here? And when the use of one is preferred over the other?
