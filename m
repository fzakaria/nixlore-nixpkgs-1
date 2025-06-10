From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openusd: propagate dependencies OpenGL
Date: Tue, 10 Jun 2025 09:19:48 +0000
Message-ID: <414827.c2958340331@nixpkgs.nixlore.dev>
In-Reply-To: <414827@nixpkgs.nixlore.dev>
References: <414827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414827#issuecomment-2958340331
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but wouldn't we instead want to `find_package` it there just without the `REQUIRED` flag so it's non-blocking?

Do you mean we can patch upstream materialx to use non-blocking find_dependency(OpenGL) in their MaterialConfig.cmake file, I have not taken this approch into account before. Now I am bit understood why openusd dev opened https://github.com/AcademySoftwareFoundation/MaterialX/issues/2421.

Also, I think the [archlinux patch](https://gitlab.archlinux.org/archlinux/packaging/packages/usd/-/blob/main/usd-find-dependency-OpenGL.patch?ref_type=heads) is more accurate to propagate dependency OpenGL, since disable PXR_ENABLE_GL_SUPPORT
will skip linking [MaterialXRenderGlsl](https://github.com/PixarAnimationStudios/OpenUSD/blob/3fdaad6b592bae0969d471be3b65e02b5cc4e004/pxr/usdImaging/bin/usdBakeMtlx/CMakeLists.txt#L6) which cover the case in my pull request to openusd.
