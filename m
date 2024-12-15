From: "NewDawn0" <NewDawn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add newdawn pkgs
Date: Sun, 15 Dec 2024 02:04:27 +0000
Message-ID: <364975.rc1885457825@nixpkgs.nixlore.dev>
In-Reply-To: <364975.rc1885070582@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev> <364975.rc1885070582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975#discussion_r1885457825
X-GitHub-Login: NewDawn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cd-up/package.nix b/pkgs/by-name/cd/cd-up/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    cp up-core $out/bin
> +    echo "#!/usr/bin/env bash" > $out/lib/SOURCE_ME.sh
> +    $out/bin/up-core --init >> $out/lib/SOURCE_ME.sh
> +    chmod +x $out/lib/SOURCE_ME.sh
> +  '';
> +  shellHook = ''
> +    source $out/lib/SOURCE_ME.sh
> +  '';

Packages like up and dirstack have a backend written in C or Rust, this binary cannot change directories. My approach to solving this problem is creating a file which when sourced provides the up and ds functions which executes the cd command the backend provides them with, thereby changing directories in the user's shell. If there is a better approach, I'll gladly change it
