From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bazel 7 PATH issues
Date: Sat, 17 Feb 2024 10:39:28 +0000
Message-ID: <289505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289505
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is here to discuss issues with PATH when using bazel 7 as packaged in nix.

When packaging bazel_7, I removed the (`action_path` patch)[https://github.com/NixOS/nixpkgs/blob/1012b2a368b12c3c5751b06123214de202e28778/pkgs/development/tools/build-managers/bazel/bazel_6/actions_path.patch] from bazel_6, because it did not make sense to have it.

But removing that patch has consequences. Some actions now run with no PATH at all. What I am unable to figure right now is how to fix that.
1. Does it also fail with vanilla bazel (I think not)
2. Why does it work with vanilla bazel (probably /usr/bin:/bin/, etc gets used by default by the _system_ or the system shell)
3. Introduce a fix that is as close as possible to what vanilla bazel users may expect.

It would be nice to setup a MWE to test it on several machines.

AFAIU the issue arises when you run a binary process (that needs no PATH set to run) but that binary ends up running system commands (using `system()` or calling a bash script) which then fails to find it's dependencies.

As mentioned in some places, we may want to tweak that path without having to recompile bazel.

See
https://github.com/NixOS/nixpkgs/pull/262152
https://github.com/NixOS/nixpkgs/pull/285544
https://github.com/sourcegraph/sourcegraph/pull/59359
and possibly some more I have forgotten.

/cc @malt3 @uri-canva @Strum355 @flurie @boltzmannrain @rickvanprim as you might be interested in this discussion.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289505
