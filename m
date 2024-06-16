From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: big opengl cleanups
Date: Sun, 16 Jun 2024 21:43:50 +0000
Message-ID: <320228.c2171897932@nixpkgs.nixlore.dev>
In-Reply-To: <320228@nixpkgs.nixlore.dev>
References: <320228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320228#issuecomment-2171897932
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Really the problem with separating the options like what you're proposing is that Mesa is all of those at the same time

Not quite and that's an issue. It's a geat implementation of most of the most critical and useful acceleration APIs but by far not all of them. I love mesa but I don't think it's a good idea to equate it with hardware acceleration as a whole. There is a world outside of Mesa and it does not support every accel API under the sky and that's an issue if you center your NixOS options around everything being mesa. Think CUDA, ROCm, oneAPI etc. or even just alternative implementations of the APIs mesa supports for which there are valid use-cases.  
This is also again quite graphics-centric thinking as there are far more hardware accelerators than just GPUs but require userspace drivers in much the same way.

> Mesa is what most people will be running

That is true but enforcing that through the design of the NixOS options is the wrong way of achieving that IMO. Ensuring the user has the most sensible drivers installed should be handled through use-case-driven sane defaults.

> Technically, we could separate OpenGL, OpenCL, Vulkan, VAAPI etc lookup paths, since they're symlinks anyway, and just link the right manifests into place, but that feels like a lot of work for questionable gain?

You don't have to do but designing it like that leaves you the option to should that become relevant. In my initial implementation I still threw them into `/run/opengl-driver` but you could totally separate it in the implementation later you wanted to.

Speaking of which, I had a draft with some progress somewhere with some more notes and discussion but I'm having a really hard time finding it. I'll link it here when I find it.
