From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: fix dependencies on Darwin/Clang16
Date: Mon, 25 Mar 2024 18:26:19 +0000
Message-ID: <298957.c2018641053@nixpkgs.nixlore.dev>
In-Reply-To: <298957@nixpkgs.nixlore.dev>
References: <298957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298957#issuecomment-2018641053
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing results:
* fflas-ffpack on x86_64-darwin failed. This is pre-existing (linbox-team/fflas-ffpack#363). 
* flint3 test suite takes too long to run under x86_64-darwin, which unfortunately blocks testing Singular. This is also pre-existing.
* Some Sage tests need to be adapted for the GAP 4.13.0 upgrade (sagemath/sage#37616). It's probably better to drop the GAP upgrade from this PR and move it to the other one (sorry!).
 
(Mildly related: We pass a bunch of flags when building fflas-ffpack on x86_64, and I think the original intention was to disable extra instruction sets but https://github.com/nixos/nixpkgs/commit/cf7b63df5b9efdef4e8e1b3261d7040199f7e671#diff-674d5fa234d898a81bc18975ded922bc971cfee426b7c25a8d1ca42b09c716a7 inadvertently changed it to *enable* instruction sets. Maybe we should drop the x86_64 special case entirely since there's the `--without-archnative` flag now.)
