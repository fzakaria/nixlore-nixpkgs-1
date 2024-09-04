From: "supinie" <supinie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: servo at 0-unstable-2024-09-09
Date: Wed, 04 Sep 2024 09:39:51 +0000
Message-ID: <337781.c2328389952@nixpkgs.nixlore.dev>
In-Reply-To: <337781@nixpkgs.nixlore.dev>
References: <337781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337781#issuecomment-2328389952
X-GitHub-Login: supinie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does this need a very old llvm version instead of using llvmPackages (which defaults to 18)? I was able to build servo without that requirement via cargo.

The dependency on llvm_14 was explicitly added [here](https://github.com/servo/servo/pull/31055) to support NixOS 23.11 - Once the build is in a working state we will look at upgrading any older dependencies copied from servo's own `shell.nix` but until that point it is most likely best to keep consistency between our build and a know working state.
