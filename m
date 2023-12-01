From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-multiplatform.qt5.qtsvg
Date: Fri, 01 Dec 2023 03:58:41 +0000
Message-ID: <269756.c1835418125@nixpkgs.nixlore.dev>
In-Reply-To: <269756@nixpkgs.nixlore.dev>
References: <269756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269756#issuecomment-1835418125
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I have to say that the strict check in `qtbase-setup-hook` is still a good litmus test. `depsTargetTargetPropagated` member (`qtbase`) of a `nativeBuildInputs` dependency (`qmake`) should be a `hostTarget`, not a `buildHost` package like in https://github.com/NixOS/nixpkgs/issues/269756#issue-2010367193

The problem here is in `stdenv.buildPlatform == stdenv.hostPlatform` check in `qmake`. It should go something like this:
```
  # qmake is a nativeBuildInput, and will be shifted back in cross-compilation chain
  # so we need to shift this check forward to compensate
  isCrossBuild = stdenv.hostPlatform != stdenv.targetPlatform;
```
(A shameless plug of #267311 from where this snippet will hopefully be gone soon.)
