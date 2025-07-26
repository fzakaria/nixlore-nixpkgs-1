From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scuba: init at 2.14.0
Date: Sat, 26 Jul 2025 23:50:32 +0000
Message-ID: <424640.rc2233455488@nixpkgs.nixlore.dev>
In-Reply-To: <424640.rc2233300822@nixpkgs.nixlore.dev>
References: <424640@nixpkgs.nixlore.dev> <424640.rc2233300822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424640#discussion_r2233455488
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scuba/package.nix b/pkgs/by-name/sc/scuba/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    # Patch in the version instead
> +    substituteInPlace scuba/version.py \
> +    --replace-fail "__version__ = get_version()" "__version__ = \"${version}\""
> +
> +    # Disable calling cargo through the make file
> +    # scubainit has already been built
> +    substituteInPlace setup.py \
> +    --replace-fail "check_call([\"make\"])" "pass"

Added indentation
