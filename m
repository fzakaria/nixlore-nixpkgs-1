From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Thu, 25 Jan 2024 07:10:23 +0000
Message-ID: <278969.c1909475285@nixpkgs.nixlore.dev>
In-Reply-To: <278969@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#issuecomment-1909475285
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we add it for this bump or is it fine to defer those changes to a presumed `1.15.0-rc.2` update?

I haven't yet submitted that patch to their project on GitLab, as I'm not sure if it aligns with their goals, but I was messing around with it on an x86_64 workstation I have access to and it does make `nvidia-ctk cdi generate` work without having to set LD_LIBRARY_PATH. It uses `dlopen()` and friends to find cuda libs, which I think is a less leaky abstraction than some of the other strategies used by nvidia-ctk to detect host libs. It does depend on us using `cudaPackages.autoAddOpenGLRunpathHook`, which I see we are already doing in this PR. If we are willing pull the patch into nixpkgs, at least for now, it would make CDI support better for NixOS. If that's something you think should be solved with the bump in this PR, by all means :) 

Also to note is the draft PR of mine has a few other patches that address some of the `/sbin/ldconfig` problems. Those were already merged into their `main` branch, just not yet on a tagged release.
