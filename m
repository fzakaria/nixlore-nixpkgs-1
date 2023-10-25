From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrapProgram --set PERL5LIB is incompatible with perl -T
Date: Wed, 25 Oct 2023 19:02:08 +0000
Message-ID: <263396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263396
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It is conventional to package perl programs using `wrapProgram --set PERL5LIB`, so that they can find their libraries. One example of this is [munin](https://github.com/NixOS/nixpkgs/blob/a26197b4e5b0726ca6de287ead20bf283786812f/pkgs/servers/monitoring/munin/default.nix#L127).

However, if the perl program uses `perl -T` (i.e. run in "taint checking" mode), this environment variable is considered "tainted" and is ignored, causing the program to fail at runtime. You can observe this in munin when running in cgi-graph mode, since [the graph generator script](https://github.com/munin-monitoring/munin/blob/e79c0f55875185a8509266ed97440862c6230791/master/_bin/munin-cgi-graph.in#L1) uses `perl -T` and will die immediately with `Can't locate Date/Manip.pm in @INC` if run.

### Steps To Reproduce
Run any wrapped program in nixpkgs that wraps PERL5LIBS and has a `perl -T` shebang.

### Expected behavior
`wrapProgram`'d perl programs work even if they use `perl -T`.

### Additional context
I'm honestly not sure what the right thing to do here is. I have a workaround for now with an overlay that strips the `-T` from all of the munin scripts, but I don't think that's a good blanket solution. There is a [perl library](https://metacpan.org/pod/perl5lib) that excludes `$PERL5LIB` from taint checking when loaded, but I don't know how to force the wrapped program to load it. I am mostly posting this in the hopes that other people who know more about perl than I do will come up with a solution.

### Notify maintainers

@bjornfor -- as the munin maintainer, since this breaks common munin use-cases, but I think the actual fix might need to be in nixpkg's perl support.

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.41, NixOS, 23.05 (Stoat), 23.05.20231011.bd1cde4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05, nixos-22.11-22.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263396
