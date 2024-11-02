From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sqlite: 3.48 will break some assumptions in the package definition
Date: Sat, 02 Nov 2024 18:52:44 +0000
Message-ID: <352802.c2453093898@nixpkgs.nixlore.dev>
In-Reply-To: <352802@nixpkgs.nixlore.dev>
References: <352802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352802#issuecomment-2453093898
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks a bunch for notifying us ahead of time!

In the process of updating the package, we'll generally notice quite quickly when assumptions change between versions but in this particular case the package definition appears quite dated and uses a manual `sed` instead of our abstractions that would error out when they didn't find the string to be patched.

Please don't worry too much about the disruption or anything. As long as there's a sensible path forward, that's not a big issue at all. I don't know about your current build system change plan but if you can get sqlite off of autoconf and onto, well, quite literally anything else that'd be great for us too as it'd likely simplify our package definition, make it more robust and especially faster.  
From our perspective: Please throw out the historical garbage, we don't want it either :)

I'm not quite sure what you mean by "downloadable" but if it's the tarball, then don't worry about it; the URL is trivial to adjust. We might also just look into building directly from source instead in this post Jia Tan era ;)

The most important thing that you as the upstream can do for us is to document it such changes. Knowing about breaking changes w.r.t. the build process is the hardest part for us as we don't usually follow upstream development closely. Changelogs are a great place to do this as that's where we'd typically go to look for important changes.  
If your changelogs say that "the tarball now uses xyz naming scheme" and that "the build system is now different in a, b, c ways", that's all we need to know to smoothly update the package and I assume the same goes for any other distro.

The package doesn't really have a dedicated maintainer right now but I'ma cc the people who have kept it updated the past few years @zowoq @trofi
