From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: discourage overrideAttrs within Nixpkgs
Date: Sat, 25 Jul 2026 16:15:41 +0000
Message-ID: <421201.c5079218224@nixpkgs.nixlore.dev>
In-Reply-To: <421201@nixpkgs.nixlore.dev>
References: <421201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421201#issuecomment-5079218224
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This came up again in `ceph: Override arrow-cpp 24 -> 23 to fix build` ([link](https://github.com/NixOS/nixpkgs/pull/542348#discussion_r3592199117)).

I'd like some guidance on how we should do that there.

Code does:

```nix
# Ceph's `s3select` code (`src/s3select`) includes `arrow/util/span.h`, which
# `arrow-cpp` removed in version 24.0.0 in favour of `std::span`:
#     https://github.com/apache/arrow/pull/49492
# This broke the Ceph build once nixpkgs' `arrow-cpp` was bumped to 24.0.0:
#     https://github.com/NixOS/nixpkgs/issues/542206
# There is no upstream Ceph fix available yet, so we vendor the last `arrow-cpp`
# version that still ships `arrow/util/span.h` (23.0.0) for use by Ceph only.
arrow-cpp.overrideAttrs (finalAttrs: { 
  version = "23.0.0";
  src = fetchFromGitHub {
    owner = "apache";
    repo = "arrow";
    rev = "apache-arrow-${finalAttrs.version}"; 
    hash = "sha256-BluUlbtGJwvlrpN/c/KziOfFh5dvzZyuCy4JZkkFea4=";
  };
})
```

Important context:

* It's nobody's goal to maintain this long-term. As soon as Ceph adds support for arrow-cpp 24, we'll drop this.
* Ceph nixpkgs maintainers and users want to avoid patching around versions in Ceph, especially for things such as storage libraries (which `arrow-cpp` is). Upstream Ceph has extensive QA testing to avoid data loss in Ceph storage clusters. Any form of data loss would be disastrous for Ceph (nixpkgs) users, as for the people/companies that need Ceph to handle large data, there is often no practical alternative for e.g. backups onto something that isn't _also_ Ceph to be able to fit the data. So we'd like to use the version that was tested upstream.
* Ceph nixpkgs maintainers do not want to burden `arrow-cpp` maintainers with maintaining an old version, including being `maintainer` on it. We'd be happy to be maintainers for that temporary Ceph workaround package.
  * In a similar situation where we revived an old version of the Python `cryptography` 40 package ([link](https://github.com/NixOS/nixpkgs/pull/334286#pullrequestreview-2235209449)) and accidentally kept the original maintainer (@SuperSandro2000 in this case), he said:
    > I don't really want to take care of this 😅
    I find this completely reasonable.
  * Correspondingly, we'd like for such a workaround-package that it is clear where that is used.
    For for example, I would not be opposed to calling such a package `arrrow-cpp_23_for_ceph`, so that if that package makes trouble for somebody else's work (say, it breaks when somebody wants to upgrade some dependency of `arrow-cpp`), they can immediately see that this package exists for a specific purpose, which might reduce their effort (e.g. because perhaps that dependency is not used in Ceph so it could be disabled).

Now, some options are:

* The `overrideAttrs`: Minimal source code change.
* Copy-paste the derivation `.nix` file.
* Do
  > try to factor out a function that can build multiple versions of the package, including the main version

  as suggested in this merged docs PR. But that seems a lot of impact on the main package version for something that will soon be undone anyway.
* Add a flag:
  > If you need to enable or disable optional functionality of a dependency, add an explicit flag to the package and use `override` instead.

  Here the flag would, however, control the `version` used.

Is there some way that combines the benefits of these?

For example, using the `overrideAttrs`, but doing it in the `arrow-cpp/` dir, so that it's easy to find next to the original?
