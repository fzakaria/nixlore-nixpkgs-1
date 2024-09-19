From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minivmac: init at 2024.06.08
Date: Thu, 19 Sep 2024 18:59:28 +0000
Message-ID: <343034.rc1767457080@nixpkgs.nixlore.dev>
In-Reply-To: <343034.patch.d88ea29d11fb@nixpkgs.nixlore.dev>
References: <343034@nixpkgs.nixlore.dev> <343034.patch.d88ea29d11fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343034#discussion_r1767457080
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minivmac/package.nix b/pkgs/by-name/mi/minivmac/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  makeFlags = [ "PREFIX=${placeholder "out"}" ];
> +
> +  configurePhase = ''
> +    ${buildPackages.stdenv.cc}/bin/cc setup/tool.c -o setup_t
> +    ./setup_t -t lx64 > setup.sh
> +
> +    # Patch hardcoded references in setup.sh to cross-aware counterparts
> +    sed -i -e "s|gcc |${stdenv.cc.targetPrefix}cc |" setup.sh

nits: if you're not relying on regexps you might as well use substituteInPlace instead
