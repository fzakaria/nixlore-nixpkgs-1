From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia cdi container's glibc confilects with host glibc
Date: Wed, 01 Jan 2025 03:53:35 +0000
Message-ID: <338511.c2566832790@nixpkgs.nixlore.dev>
In-Reply-To: <338511@nixpkgs.nixlore.dev>
References: <338511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338511#issuecomment-2566832790
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right. So in my case, I'm using `pkgs.dockerTools.streamLayeredImage` to build my container, which, according to these [docs](https://github.com/NixOS/nixpkgs/blob/85163d3c74112fa8033d18881af9410cebb38323/doc/build-helpers/images/dockertools.section.md?plain=1#L48) is essentially equivalent to using `FROM scratch` in a dockerfile.

I guess an obvious step that I should probably take here is to see if I still see the issue if I use a more "normal" container image.

One thing that might be helpful to me here is if I could figure out exactly how to closely reproduce the way that containerd is calling runc in my k3s setup, in particular so that I can trigger all the relevant cdi hooks. I've done a bit of googling and reading through code, but feeling a bit like I don't want to go down this rabbit hole with everything else that is on my plate.

@ereslibre do you have any tips about the best way to approach debugging cdi hooks in a way where you get a bit more control of things? I might take a look at podman and see if I can reproduce the issue that way, but figuring out how to do it with containerd/runc seems kind of intractably complicated.
