From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz-after-bootstrap: init at & 5.6.4 add to release blockers
Date: Fri, 21 Mar 2025 02:11:48 +0000
Message-ID: <391569.c2742078027@nixpkgs.nixlore.dev>
In-Reply-To: <391569@nixpkgs.nixlore.dev>
References: <391569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391569#issuecomment-2742078027
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why would differing outputs should be expected?

These are different sources that may have different files that can affect the build. Nix is (largely) built on the assumption that with the same inputs, you *should* get the same outputs; this is directly against that and should thus be expected

> Can you provide examples?

From a quick test with curl:

```nix
curl.overrideAttrs (finalAttrs: {
  src = fetchFromGitHub {
    owner = "curl";
    repo = "curl";
    tag = "curl-${lib.replaceStrings ["."] ["_"] finalAttrs.version}";
    hash = "sha256-Q6vGENvtpxuhehhyMSz/Q6NmJkhJgp3Vccf5H23+rrs=";
  };
})
```
The build fails outright due to the missing files in the maintainer tarball

```
error: builder for '/nix/store/5ahxb3cszca6kv1k8jmi37pkza62jnds-curl-8.12.1.drv' failed with exit code 1;
       last 5 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/gyv2xv3cd0pnh6fn1asnfxanxw3n0x3i-source
       > source root is source
       > Running phase: patchPhase
       > substitute(): ERROR: file './config.guess' does not exist
       For full logs, run 'nix log /nix/store/5ahxb3cszca6kv1k8jmi37pkza62jnds-curl-8.12.1.drv'.
```

A project I personally work on -- [Prism Launcher](https://prismlauncher.org) -- distributes both the generated source tarball, as well as a custom tarball including our submodules (since GitHub will not include them by default). You can see them [here](https://github.com/PrismLauncher/PrismLauncher/releases/tag/9.2)

This setup can make it pretty easy to accidentally include the dependencies we vendor over the systems, which is basically required for many distributions that don't happen to package the sometimes obscure libraries we use. We have tried our best to avoid this issue by adding proper guards to *when* our CMake configuration will decide to fallback to our vendored dependencies, but this is a problem I've actually had to help other packagers with and still have [a small "workaround" for](https://github.com/NixOS/nixpkgs/blob/abb72897317002c2bf7f2d01d06c41f93340f9c2/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix#L43-L46)

There are probably many more examples of this, with some being much harder to catch. This is just what first came to mind tonight

> Unfortunately, in nixpkgs we don't have anything that triggers a red alarm if it starts failing appart for release blockers.

Yep, this is something that would probably need some kind of specific/individual monitoring IMO. I have no idea what that would *be*, but hey 😆 

> Indeed, this also should only be active on packages that build reproducibly.

There would still be an issue in cases where a package no longer is reproducible, but if it's not a channel blocker or anything, I'm really just nitpicking

> There is no such thing as a "innocuous" difference between two artifacts

When the two artifacts are technically built from different sources, there most definitely can be. This is why the Reproducible Build projects explicitly defines "reproducible builds" as (emphasis mine)

> A build is reproducible ***if given the same source code***, build environment and build instructions, any party can recreate bit-by-bit identical copies of all specified artifacts.

---

> This is not about providing a magical solution to all supply chain security issues, this is about provided a mitigation to attacks using malicious tarballs.

Of course, and I'll admit I was getting pretty out of scope there with the first instance. The second -- referring to payloads split across the actual Git repo and the maintainer tarball -- is still a bit worrying to me though, as the release tarballs exist as a sort of root of trust with this implementation. How reliable is checking the artifacts of two different sources for the actions of a bad actor in one, when that same bad actor controls *both* sources?

> I disagree, as Daniel Stenberg explains, it is often the case that the content differ between the source code and the release tarball. On the other hand, if the software is reproducible and the release tarball doesn't contain anything that could influence the build process, both artifacts should be identical.

I would put a *lot* of emphasis on the *if* here. While reproducibility is common in Nixpkgs, having files that may influence the build seems to be at least somewhat common in release tarballs as well -- with Daniel Stenberg's curl being a small example of this, as shown above
