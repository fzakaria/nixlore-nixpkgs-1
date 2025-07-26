From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scuba: init at 2.14.0
Date: Sat, 26 Jul 2025 23:46:40 +0000
Message-ID: <424640.rc2233447046@nixpkgs.nixlore.dev>
In-Reply-To: <424640.rc2233300985@nixpkgs.nixlore.dev>
References: <424640@nixpkgs.nixlore.dev> <424640.rc2233300985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424640#discussion_r2233447046
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scuba/package.nix b/pkgs/by-name/sc/scuba/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    # scubainit has already been built
> +    substituteInPlace setup.py \
> +    --replace-fail "check_call([\"make\"])" "pass"
> +  '';
> +
> +  preBuild = ''
> +    # Copy scubainit into the build tree
> +    cp ${scubainit}/bin/scubainit scuba/scubainit

It seems the same regardless if I copy or symlink the file. The result contains a real copy of `scubainit` so I don't think it de-duplicates anything after the build. However, it removes one copy from the build so it's worth changing anyway.
