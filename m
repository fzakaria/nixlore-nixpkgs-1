From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openusd: propagate dependencies OpenGL
Date: Tue, 10 Jun 2025 09:27:22 +0000
Message-ID: <414827.c2958364210@nixpkgs.nixlore.dev>
In-Reply-To: <414827@nixpkgs.nixlore.dev>
References: <414827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414827#issuecomment-2958364210
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mean we can patch upstream materialx to use non-blocking find_dependency(OpenGL) in their MaterialConfig.cmake file

somewhere in materialx, yes. i haven't looked into the project to know if i'd add it to that specific file

> Also, I think the [archlinux patch](https://gitlab.archlinux.org/archlinux/packaging/packages/usd/-/blob/main/usd-find-dependency-OpenGL.patch?ref_type=heads) is more accurate to propagate dependency OpenGL, since disable PXR_ENABLE_GL_SUPPORT
will skip linking [MaterialXRenderGlsl](https://github.com/PixarAnimationStudios/OpenUSD/blob/3fdaad6b592bae0969d471be3b65e02b5cc4e004/pxr/usdImaging/bin/usdBakeMtlx/CMakeLists.txt#L6) which cover the case in my pull request to openusd.

that does seem smart!
