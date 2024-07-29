From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create vcpkg builder
Date: Mon, 29 Jul 2024 14:27:53 +0000
Message-ID: <330859.c2256097040@nixpkgs.nixlore.dev>
In-Reply-To: <330859@nixpkgs.nixlore.dev>
References: <330859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330859#issuecomment-2256097040
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been experimenting with this for a little while now. Based on what I found, I think I would categorize the different builds into these 3 groups, ordered by difficulty.

1. [Classic mode](https://learn.microsoft.com/en-us/vcpkg/concepts/classic-mode) project without a baseline

This is relatively straight forward. Using the already packages `vcpkg` instance with cli flags `--downloads-root` or `--x-asset-sources`, we can store the inputs needed to build offline in a FOD. Depending on how old the software is, it *should* go smooth. It does not need a `.git` directory. If it does not build, you can override `vcpkg`'s revision to an older version (and open an issue upstream).
  
2. Classic mode project with a baseline / [Manifest mode](https://learn.microsoft.com/en-us/vcpkg/concepts/manifest-mode) project with no external registries

Not as straight forward. You will need the `.git` directory to check out different revisions for different ports. For context, [`.git` is not deterministic](#8567). #328937 and #329939 are attempts to make this work.

Another thing to note is that you will need to bring the modified vcpkg instance with you to the build derivation or at least be able to check out the baseline in the offline sandbox. If the baseline is incorrect during buildtime, `vcpkg` will try to pull versions of the dependencies that you do not have stored in the FOD with assets/downloads. If we are going to store modified `vcpkg` instances in FODs, we'll need to make sure there are no `/nix/store` references here. Maybe disable `patchShebangs`, or at least add a config flag to the package so we can have non-patched versions for FOD use in the builder?

As a side note, I have gotten a classic project with baseline to build by overriding the nixpkgs-package's revision + hash, and and patching the project source to remove the baseline. This effectively transforms it into a classic mode project without a baseline.
  
3. Manifest project with external registries

These are projects which pull resources for `vpckg` to use from multiple sources named ["registries"](https://learn.microsoft.com/en-us/vcpkg/concepts/registries). We might want to create a FOD for each registry to let the user patch them individually. Each registry will itself depend on its git history. Just like the previous group, both the vcpkg instance and also the registries with correctly configured baselines will needed in the offline build sandbox.

---

There are also things like external registries with toolchain files that needs patching, but most of that can probably be handled on a case by case basis for now.

There also something inbetween here, where you can add a single [vcpkg overlay](https://learn.microsoft.com/en-us/vcpkg/concepts/overlay-ports) to a classic project, mimicking the behaviour of a manifest project with a single external registry. Not entirely sure how to fit that puzzle piece into the picture, but you can at least download its correct revision as a FOD and point to it with the environment variable `VCPKG_OVERLAY_PORTS`.
