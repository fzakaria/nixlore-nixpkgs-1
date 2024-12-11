From: "lromor" <lromor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel_7: Inconsistent behavior between `nix-shell` and `nix develop`
Date: Wed, 11 Dec 2024 10:41:54 +0000
Message-ID: <359895.c2535489729@nixpkgs.nixlore.dev>
In-Reply-To: <359895@nixpkgs.nixlore.dev>
References: <359895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359895#issuecomment-2535489729
X-GitHub-Login: lromor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That patch might break remote building, caching and reproducibility if the output of binaries you invoke changes based on the environment variables.

True that, I wish there was a way to just leak inside `NIX_LD_LIBRARY_PATH` with a set of standard minimal libraries such as libstdc++, libc, etc.. so that pulled binaries can resolve those during the loading phase, mimicking the behavior of bazel in other distros. At the same time, I saw also other "non reproducible" environment variables already present in bazel such as TEMPDIR.

Compared to other distros, by using nix flakes and by pinning the system libs, you could achieve even better reproducibility and hermeticity than on other distros. I think something similar is already done in the currently wrapped "bash" script passed to bazel during configuration. It is a hack, but it feels it would give some extra flexibility to bazel projects.
 
> I think in general using bazel from nix outside of `buildBazelPackage` doesn't work very well.

Yeah I understand that, but as a nixos user I don't want to give up on building or developing projects on my system without having to rely on buildFHSUserEnv. Passing a well defined set of shared libraries loadable from the bazel sandbox sounds to me a reasonable approach. What do you think? Could also still be called a nix hack, nothing wrong with that.
