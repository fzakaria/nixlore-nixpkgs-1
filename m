From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sat, 20 Sep 2025 21:37:34 +0000
Message-ID: <398587.rc2365840239@nixpkgs.nixlore.dev>
In-Reply-To: <398587.rc2347249559@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.rc2347249559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2365840239
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/default.nix b/pkgs/tools/networking/networkmanager/default.nix
> @@ -118,8 +118,6 @@ stdenv.mkDerivation (finalAttrs: {
>      # almost cross-compiles, however fails with
>      # ** (process:9234): WARNING **: Failed to load shared library '/nix/store/...-networkmanager-aarch64-unknown-linux-gnu-1.38.2/lib/libnm.so.0' referenced by the typelib: /nix/store/...-networkmanager-aarch64-unknown-linux-gnu-1.38.2/lib/libnm.so.0: cannot open shared object file: No such file or directory
>      "-Ddocs=${lib.boolToString (stdenv.buildPlatform == stdenv.hostPlatform)}"
> -    # We don't use firewalld in NixOS
> -    "-Dfirewalld_zone=false"

We have:

> [Eval Summary](https://github.com/NixOS/nixpkgs/actions/runs/17876870450?pr=398587) — Package: added 0, removed 0, changed 387 — Rebuild: linux 385, darwin 3 

And also:

> **10.rebuild-nixos-tests**: This PR causes rebuilds for all NixOS tests and should normally target the staging branches.

387 rebuilds in `pkgs` isn't too bad, but a rebuild of the full nixos test suite is significant. You _may_ need to target staging.

Also: I had issues building some of the reverse dependencies in https://github.com/NixOS/nixpkgs/pull/398587#issuecomment-3299267646 and https://github.com/NixOS/nixpkgs/pull/398587#issuecomment-3300415551.

I'm wondering at this point if it'd be simpler to open a dedicated PR for the networkmanager package changes; otherwise this PR could get bogged down dealing with mass rebuilds and identifying issues with broken reverse dependencies.

I'm also curious how others [are testing this](https://github.com/NixOS/nixpkgs/pull/398587#issuecomment-3314329898) without running into the rebuild issues.
