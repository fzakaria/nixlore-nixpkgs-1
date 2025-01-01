From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia cdi container's glibc confilects with host glibc
Date: Wed, 01 Jan 2025 03:50:19 +0000
Message-ID: <338511.c2566832084@nixpkgs.nixlore.dev>
In-Reply-To: <338511@nixpkgs.nixlore.dev>
References: <338511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338511#issuecomment-2566832084
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see you are using nvidia-container-toolkit 1.17.3. Where did you get this version from? #367769?

yes I cherry-picked your branch onto nixos-unstable to use this version.

> You could try with the nvidia-container-toolkit currently in master (1.15.0-rc.3) and report back if you also see weird behaviors, it would be very useful.

The reason I cherry picked your branch is to see if it fixed things. Sadly it did not.

> I'm not so sure this problem has to do with dynamic linking. The error is "illegal instruction", what makes you think it is related to dynamic linking?

The fact that:

* Somehow setting LD_LIBRARY_PATH seems to fix the issue in certain cases
* The fact that if I run the command in hooks manully with the same arguments I don't see the same issue

It may not be dynamic linking though, but its certainly something about the environment (in my case is k3s -> containerd -> runc) that makes it so that the command fails. I even tried a very sloppy overlay to try to get around the command blowing up and the issue still causes a short circuit in runc (https://github.com/colonelpanic8/dotfiles/blob/3ea17f5a024894f5d9cd449e58e7dc28482fd2e2/nixos/nvidia-container-toolkit-overlay.nix#L26).



> 1. nvidia-ctk cdi generate is the process that generates the /var/run/cdi/nvidia-container-toolkit.json

Yes, I'm aware. There is obviously no issue with this at all, since the json gets generated.

Things changed after your version bump, but now the hook commands are all invocations of `nvidia-cdi-hook` and these are precisely the hook commands that are failing with "stack smashing".

> the Ubuntu image knows nothing about `libcuda` and similar libraries that are mounted from the host when you forward your GPU's; it's common for these images to also have a ldcache.so already generated that contain an index of all the libraries present in the system.

Right. So in my case, I'm using `pkgs.dockerTools.streamLayeredImage` to build my container, which, according to these [docs](https://github.com/NixOS/nixpkgs/blob/85163d3c74112fa8033d18881af9410cebb38323/doc/build-helpers/images/dockertools.section.md?plain=1#L48) is essentially equivalent to using `FROM scratch` in a dockerfile.

I wonder if the issue could have to do with the fact that they are making certain assumptions (fhs?) with their cdi hooks. Interestingly, though, I know that some previous version of my k3s setup with CDI that used nvidia-container-toolkit DID in fact work, so if this is whats causing the breakage, its something that has been introduced in the last two or three months (either in nixpkgs or nvidia-container-toolkit, I would assume).
