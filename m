From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cuda_compat drivers when available
Date: Wed, 15 Nov 2023 09:45:33 +0000
Message-ID: <267247.c1812118925@nixpkgs.nixlore.dev>
In-Reply-To: <267247@nixpkgs.nixlore.dev>
References: <267247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267247#issuecomment-1812118925
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, what I'm saying might not make a lot of sense, because I thought `autoAddOpenGLRuntimeHook` was somehow automagically added, but it's not, it also needs to be added to the native build inputs of every CUDA package as well.

Also, there is a kind of a bootstrapping issue, because `cuda_compat` is also patched using the same hook, which makes an infinite loop (as the hook uses `cuda_compat` itself). One possibility would be to filter out the nativeBuildInputs of `cuda_compat`, but I believe we can't remove the whole `addOpenGLRuntimeHook`, because `cuda_compat` probably still needs to access to the other shared libraries in `/run/opengl-driver`. I'll try that first, but if that doesn't work - as I expect - then your suggestion of having a separate build input for adding cuda_compat might indeed by easier to work with.
