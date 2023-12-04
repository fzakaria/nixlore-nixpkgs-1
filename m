From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-multiplatform.qt5.qtsvg
Date: Mon, 04 Dec 2023 07:25:36 +0000
Message-ID: <269756.c1837976928@nixpkgs.nixlore.dev>
In-Reply-To: <269756@nixpkgs.nixlore.dev>
References: <269756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269756#issuecomment-1837976928
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `depsTargetTargetPropagated` member (`qtbase`) of a `nativeBuildInputs` dependency (`qmake`) should be a `hostTarget`

Which will probably pull qmake-the-binary out of the PATH and also break the build.

Another piece of the puzzle is `pyqt-builder` that determines the target platform by contents of `QMAKE_XSPEC` string that is compiled into qmake-the-binary. Doesn't seem to be a big deal if we're doing Linux to Linux or Darwin to Darwin, but it can matter if we're targeting Android or iOS.

UPD: And I'm completely forgetting that qmake-the-binary itself relies on this baked-in XSPEC. So we can't really use the binary from `buildHost` package without modifications to setup hooks.

So maybe the right solution for mixed-arch packages is to force a `hostTarget` version of `qtbase` into `propagatedBuildInputs` of qmake-the-package and `nativeBuildInputs` of some other packages?

UPD: Ah, yeah, we're already doing this, but in `qtModule` instead of `qmake`, so it really works only inside the walled garden of `qt5`.
https://github.com/NixOS/nixpkgs/pull/264965/files#r1382497243
https://github.com/NixOS/nixpkgs/pull/264965/files#r1382503226
