From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages: remove --replace in some non-trivial cases
Date: Fri, 04 Jul 2025 14:24:08 +0000
Message-ID: <422428.rc2185495372@nixpkgs.nixlore.dev>
In-Reply-To: <422428.patch.420f7cc4b7d0@nixpkgs.nixlore.dev>
References: <422428@nixpkgs.nixlore.dev> <422428.patch.420f7cc4b7d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422428#discussion_r2185495372
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virtualenvwrapper/default.nix b/pkgs/development/python-modules/virtualenvwrapper/default.nix
> @@ -29,51 +31,58 @@ buildPythonPackage rec {
> [...]
>      export PATH="${python}/bin:\$PATH"
>      export VIRTUALENVWRAPPER_PYTHONPATH="$PYTHONPATH:$(toPythonPath $out)"
>      source "$wrapped"
>      EOF
> 
> -          chmod -x "$wrapped"
> -          chmod +x "$wrapper"
> -        done

This part was a victim of the treewide reformat.
I assume the original author forgot about the fact that multiline strings strip leading whitespace up to a certain point.
