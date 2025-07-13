From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] datalad: 1.2.1 -> 1.2.2, add missing runtime dependency, remove obsolete substitution, add maintainer
Date: Sun, 13 Jul 2025 15:59:27 +0000
Message-ID: <387986.rc2203435433@nixpkgs.nixlore.dev>
In-Reply-To: <387986.patch.3ff9afad433d@nixpkgs.nixlore.dev>
References: <387986@nixpkgs.nixlore.dev> <387986.patch.3ff9afad433d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387986#discussion_r2203435433
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
> @@ -73,6 +73,10 @@ buildPythonPackage rec {
>      git
>    ];
>  
> +  propagatedBuildInputs = [
> +    git-annex
> +  ];
> +

Non-Python dependencies must be added by wrapping or patching according to the contributing guidelines https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines

> Non-python runtime dependencies should be added via explicit wrapping or patching (using e.g. substituteInPlace), rather than through propagation via dependencies/propagatedBuildInputs, to reduce clutter in $PATH.
