From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-multiplatform.qt5.qtsvg
Date: Wed, 06 Dec 2023 19:20:07 +0000
Message-ID: <269756.c1843546096@nixpkgs.nixlore.dev>
In-Reply-To: <269756@nixpkgs.nixlore.dev>
References: <269756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269756#issuecomment-1843546096
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So maybe the right solution for mixed-arch packages is to force a `hostTarget` version of `qtbase` into `propagatedBuildInputs` of qmake-the-package and `nativeBuildInputs` of some other packages?

And if somebody uses `overrideScope` on qt5 and changes `qtbase` we will again get two versions of it in one build because in `makeScopeWithSplicing'` only `pkgsHostTarget` get the news. It will even build in most cases if we're accurate to propagate the old version only for the sake of qmake-the-binary. So we'll still need to relax the check in `qtbase-setup-hook` or move qmake&co to a separate output.

UPD: Except that I can't find a way to get the proper version of `qtbase` from qmake-the-package point of view, that is `targetTarget`, to shove it explicitly into `propagatedBuildInputs` . So `echo $dev >> $dev/nix-support/propagated-native-build-inputs` it is. It even works.
