From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_bazel=5F7_7.1.2_=E2=86=92_7.3.x?=
Date: Fri, 16 Aug 2024 17:21:16 +0000
Message-ID: <318833.c2293878712@nixpkgs.nixlore.dev>
In-Reply-To: <318833@nixpkgs.nixlore.dev>
References: <318833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318833#issuecomment-2293878712
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok to walk through it a little bit:
- I take a built Bazel 7.3, patch it, and wrap it in FHS. I found just patching did not work, but I'm not sure if it needs both at once?
- I use bootstrap Bazel to vendor all deps with `bazel vendor` for a fixed-output derivation.
- Build Bazel with as little change to the existing drv as possible. To prevent it from fetching things due to timestamps on the marker files, I pin every repo it has in `VENDOR.bazel`. To enable offline builds, we need to set `--repository_disable_download`, _not_ `--nofetch`. Also, for some reason `py_binary` rules were building python zips, so I had to add `--nobuild_python_zip`.

It's still kind of messy, but I don't let mess get in the way of a PR unless there's too much of it or I don't have enough time to self-review.

More serious gaps:
- Haven't updated tests. I imagine those will change in the same way so it might be nice either to get out of the bootstrap first or have a single wrapper for the bootstrap that we can use to create Bazel offline drvs, maybe even replacing `buildBazelPackage`? One thing I don't know is how well `bazel vendor` performs when you aren't as all-in on bzlmod as Bazel's own build.
- Related to above issue, if `bazel vendor` is hard to use as a standard deps fetch more generally, should we consider keeping Bazel 7.3 as a separate package for now and moving forward with replacements for things that can use it? That's the only reason I have kept them separate for now.
- No darwin testing. But my understand is that the darwin build is already pretty broken/not practically usable, even though it builds?

If anyone has more info about those gaps, I'll feel more comfortable putting this up for review.
