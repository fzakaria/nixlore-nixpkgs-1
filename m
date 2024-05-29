From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mesa 24.1
Date: Wed, 29 May 2024 07:56:21 +0000
Message-ID: <306791.c2136778883@nixpkgs.nixlore.dev>
In-Reply-To: <306791@nixpkgs.nixlore.dev>
References: <306791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306791#issuecomment-2136778883
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried on an Nvidia GPU (RTX 4090) to test the new NVK drivers with Vulkan 1.3 support, but unfortunately no Vulkan app launches (getting segmentation faults and out of memory errors on start). I don't think this is NixOS specific though, looks like my hopes for Nvidia on Mesa 24.1 were a bit too high. :') OpenGL works fine (tried Firefox, some WebGL websites, YouTube videos in 4K, Epiphany, VS Code, glxgears, sway, Gnome) and is even quite performant (~70% of the FPS I see on proprietary drivers for glxgears with swapinterval 0).

Edit: upstream issue is at https://gitlab.freedesktop.org/mesa/mesa/-/issues/11166
Edit 2: ok the referenced issue mentions a commit that is not even part of Mesa 24.1, so that's strange, must be something else then on my side...
Edit 3: NVK modifiers have been backported to 24.1 in this commit so it's likely causing my issues after all: https://gitlab.freedesktop.org/mesa/mesa/-/commit/9e27390d68bf15ca90b92a11b162b93c841e0659
