From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nix: 2.18 -> 2.24
Date: Fri, 13 Sep 2024 11:36:29 +0000
Message-ID: <335342.c2348732397@nixpkgs.nixlore.dev>
In-Reply-To: <335342@nixpkgs.nixlore.dev>
References: <335342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335342#issuecomment-2348732397
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Status

The update seems to be in a good state. If we need to address any other issues, please report them.

Summary so far:

- [x] various programs that link against Nix
- [x] performance issue; see below
- [x] Nix 2.19/2.20 regressions (unless there's more to report); see below
- [x] `nixStatic`; see below
  - [ ] check that ofborg agrees for the other systems
- [x] devenv worker protocol stall
- [x] https://github.com/NixOS/nix/issues/10431
- [x] patched unsafe NAR unpacking
- [ ] non-critical (will do) [document/improve a regex in a test](https://github.com/NixOS/nixpkgs/pull/335342/files#r1720854331)

# Details

> I’m pretty strongly opposed to merging this when [NixOS/nix#11098](https://github.com/NixOS/nix/issues/11098) hasn’t been addressed at all. The UX regression for macOS flakes users on 2.19+ is severe.

We are mitigating the performance issue:
- We've restored the caching of `github:` and tarball-based store paths, avoiding expensive Nixpkgs copying https://github.com/NixOS/nix/issues/11285
  - does not apply when hacking on Nixpkgs itself; the new CLI has never been fast enough for that in my opinion; would recommend `nix-build`, though we are making progress on this
- We are planning further improvements for 2.25. It's been a year since 2.18, and while we've had plenty of user testing through the Nix flake and `nixVersions.*`, delaying further would risk shortening the time frame for fixes before the NixOS release.



> I have no clue about the state of affairs here. But wasn’t there a reason this didn’t happen before? Is this reason gone now?

We've had a regressions around the time of Nix 2.19/2.20 that have been addressed.
The subsequent two releases saw us continue to work on builtin fetching, as we had decided to focus on fixing and stabilizing that, as a component of the stabilization of Flakes, not expecting April/May to be as chaotic as it was to focus on releasing into Nixpkgs/NixOS, not helped by uncertainty around Nixpkgs `nix` maintainership and a lack of defined process around this in Nixpkgs.

While admittedly the issue tracker contains new regressions since 2.18, they are outweighed by fixes that have not been backported to that release. The only significant regression is in `fetchGit`/`fetchTree` for git repositories that previously made use of impure Git functionality. While this is a serious issue causing hash changes in some cases, and it is inconvenient while collaborators upgrade, it is an unavoidable bugfix.

> > nixStatic should be a hard blocker on merging this.

This has been fixed, and I've added the static build to the `tests` attribute, so it is a blocker now.
