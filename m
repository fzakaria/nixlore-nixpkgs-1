From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbcl: read memory from envvar
Date: Mon, 13 May 2024 05:32:04 +0000
Message-ID: <303891.c2106687756@nixpkgs.nixlore.dev>
In-Reply-To: <303891@nixpkgs.nixlore.dev>
References: <303891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303891#issuecomment-2106687756
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There apparently was some interaction between staging* changes (PR #309297) and this PR, resulting into sbcl build [being broken on x86_64-linux](https://hydra.nixos.org/build/259274666) (and thus all of `sbclPackages`).

The failure "first appeared" on an automatic merge from master to staging-next (42828a757c7423f7cc4f6875713a11f940c4b054). The packages build and are in cache.nixos.org for both parents, but broken at that commit - and that's how it's in the current nixpkgs master now :-/

(I was now testing with sbclPackages.cl-colors2 in particular, but sbcl build itself gets broken.)
The automatic merge happened after the last staging-next eval on Hydra, so I didn't notice.
