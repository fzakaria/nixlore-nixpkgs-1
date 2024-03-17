From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Sun, 17 Mar 2024 13:07:05 +0000
Message-ID: <295557.c2002457953@nixpkgs.nixlore.dev>
In-Reply-To: <295557@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#issuecomment-2002457953
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How often is `refresh-tarballs.bash` run? I'm hesitant about causing stdenv rebuilds on Darwin more often because CI already has such a hard time keeping up.

`refresh-tarballs.bash` is run [manually](https://github.com/NixOS/nixpkgs/tree/master/maintainers/scripts/bootstrap-files) . this change will reduce pressure on hydra as the stdenvBootstrapTools job will not have to build all the tools under the llvm11 stdenv but can use the cached ones already built with the default stdenv.
