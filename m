From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elm-land: fix elm-land build
Date: Sat, 15 Feb 2025 17:38:19 +0000
Message-ID: <382339.c2661018936@nixpkgs.nixlore.dev>
In-Reply-To: <382339@nixpkgs.nixlore.dev>
References: <382339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382339#issuecomment-2661018936
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zupo I have a feeling that complications with packaging this package are same as for many other packages we already successfully package but with added complication we don't have solution at hand for - esbuild.

My approach to fixing these is outlined in `elmPackages.lib` - this part disables the installation of binaries which we won't work. Instead of that we manually symlink correct binaries from the nix store in the right place https://github.com/NixOS/nixpkgs/blob/e34669ce4c7d5cf7a7b9f6b3477ac743897803a4/pkgs/development/compilers/elm/lib/default.nix#L10-L19

I wonder if we could not use similar approach for this. Simply fetch the repo, patch up things in `node_modules/.bin` to symlinks to correct binaries for the platform from nix-store (like elm or esbuild) and then let the npm build do the build. It should work because if it calls the binaries in node_modules we patched up they will be the correct versions for the platform.
