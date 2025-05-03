From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnv: PKG_CONFIG_PATH is not set properly
Date: Sat, 03 May 2025 11:34:06 +0000
Message-ID: <403540.c2848582368@nixpkgs.nixlore.dev>
In-Reply-To: <403540@nixpkgs.nixlore.dev>
References: <403540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403540#issuecomment-2848582368
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900

> Those really should just be unset, honestly.

In principle, I agree with you that `buildFHSEnv` shouldn't have to set `PKG_CONFIG_PATH` (or `NIX_CFLAGS_COMPILE` or `ACLOCAL_PATH` or any of the other env vars). Unfortunately, the version of `pkg-config` that is packaged in nixpkgs doesn't check the default FHS paths when `PKG_CONFIG_PATH` is unset. I am assuming, that this was done intentionally so that non-sandboxed builds on non-NixOS systems don't accidentally pick up the host dependencies.

However, this seems to happen even with `pkg-config-unwrapped` or `pkg-configUpstream`. So in practice, there is no distinction between "I need `pkg-config` during a nix build" and "I want to use `pkg-config` as a standalone package on the host system". And so `buildFHSEnv` needs to set these env vars to accurately emulate an FHS compliant host when using the `nixpkgs` version of `pkg-config`.

---

> Building software in fhsenvs is not something we support or should encourage.

The docs for `buildFHSEnv` state that (emphasis mine)

> buildFHSEnv provides a way to build and run FHS-compatible lightweight sandboxes. It creates an isolated root filesystem with the host's /nix/store, so its footprint in terms of disk space is quite small. This allows you to run software which is hard or unfeasible to patch for NixOS; <ins>**3rd-party source trees with FHS assumptions**</ins>, games distributed as tarballs, software with integrity checking and/or external self-updated binaries for instance.

My reading of "source trees with FHS assumptions" was that it was explicitly about building software with horrible bespoke/hardcoded build systems with FHS assumptions (or worse, with "Ubuntu assumptions" *yikes*). Of course, I would prefer to build stuff the nix/nixpkgs way, but it should be recognized that this is not always possible or viable (either because the "bespoke build system" is just **that** horrible or because I need to get some obscure/proprietary software working **yesterday** for some one-off task and "properly" packaging it is just not worth the effort).

Note that here I am talking specifically about **users** of NixOS/nixpkgs. It is perfectly reasonable to disallow building software inside `buildFHSEnv`s in nixpkgs itself (not sure if bubblewrap would even work inside the nix sandbox).
