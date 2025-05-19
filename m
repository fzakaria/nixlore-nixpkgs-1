From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openvscode-server: 1.88.1 -> 1.99.3
Date: Mon, 19 May 2025 15:58:51 +0000
Message-ID: <383648.c2891537301@nixpkgs.nixlore.dev>
In-Reply-To: <383648@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648#issuecomment-2891537301
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still getting hash mismatch on aarch64-darwin
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/7s1kc5y5z2zzq32blampm0pyrjqb79bq-openvscode-server-node-modules.drv':
>          specified: sha256-nNr5vizZ8UwE0B08hDvLBLZYAfCA/5eSTOrqunfA574=
>             got:    sha256-tb8f8l+vRsRw3yfoeLilPRJWBGqms8LsmNPBjJdqEEU=
> error: 1 dependencies of derivation '/nix/store/7f2pi1bz9jfwi5vxpfb8ssbrp8c57530-openvscode-server-1.99.3.drv' failed to build
> ```

Pretty sure that's due to building on darwin. Solution might be to get a separate hash for darwin, or to drop darwin support outright, if no darwin co-maintainer can be found.

Might also revisit the approach that buildNpmPackage is using and try to adapt it for multiple node_modules sub-folders.

Before deciding: @aduh95 could you run `( cd $(nix-build . -A openvscode-server.nodeModules) && find . -type f \( -exec sha1sum {} \; \) ) | sort -k 2 > node_module_hashes` and post the result?

Or better yet: tell me which files are different from https://gist.github.com/bendlas/573e5819df686c5085e5f933170ba711
