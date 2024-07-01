From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.28 -> 0.4.32
Date: Mon, 01 Jul 2024 21:36:22 +0000
Message-ID: <318995.c2201114817@nixpkgs.nixlore.dev>
In-Reply-To: <318995@nixpkgs.nixlore.dev>
References: <318995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318995#issuecomment-2201114817
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello @SomeoneSerge,
> 
> We are sorry to hear that hermetic Python setup breaks your workflow . I would like to learn more about it, specifically if it is a technical breakage or more in the realm of depending on downloaded python being against your established policies.
> 
> Either way, your issues could be solved without non-hermetic behavior (please check my response in [jax/issues/22216](https://github.com/google/jax/issues/22216#issuecomment-2201096628) for details).
> 
> Let me to address a few of the raised concerns directly in this thread
> 
> > random executables from the internet
> 
> The downloaded Python interpreters are not of questionable origin and are not random at all. The actual packages to download, together with their SHA256 sums are specified directly in [rules_python](https://github.com/bazelbuild/rules_python), which is an officially supported product. If you trust [bazel](https://github.com/bazelbuild/bazel) to build your project (which must be the case here) you should trust rules_python as one of its core components as well. The actual python binaries used are based on https://github.com/indygreg/python-build-standalone, if that does not satisfy your standards, you may always provide your own python interpreter and exactly that one will be used in your build.
> 
> > is not the kind of reproducibility Nixpkgs is after
> 
> I would like to know more about how reproducibility is defined in Nixpkgs, but either way one of hermetic Python's major goals is to actually increase reproducibility. Hermetic Python locks all of the key dependencies together with their SHA256 sums, so entire Python ecosystem in the build is fully locked and remains the same regardless of the surrounding environment and depends only on the corresponnding git commit which updates/changes those dependencies directly in the source tree.
> 
> **Downloading anything from the internet in general.** One way or another any bazel build always downloads lost and lots of dependencies form the internet every time. Those dependencies are always specified with corresponding SHA256 sums, which should reduce the probability of any malicious attack. The fact of downloading the same thing every time regardless of the actual environment is explicitly designed to ensure reprehensibility of every build, not to make it worse. It is a cornerstone of bazel's design, and you should use bazel only if that is acceptable for your case. Python was just one of the few inconsistent with that paradigm parts of the dependency resolution mechanism which we are finally cleaning up here.

Thank you @vam-google for this very detailed answer.
Indeed, it is quite challenging (well impossible) for nix derivation to implicitly fetch some resources from the internet at build time. Nix is adopting a similar strategy as what you described regarding `rules_python`. The issue here is that we can't satisfy both build systems simultaneously.
I think that the most sensible option for us is to provide bazel with our own python interpreter and dependencies.
The goal for us is now to find a way around those restrictions in order to successfully build jaxlib from source.

The answer to @SomeoneSerge's issue looks like a good starting point !
