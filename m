From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.05] apptainer, singularity: precede system-level bin paths in `defaultPath` and fix `singularity` image running
Date: Thu, 01 Aug 2024 03:58:52 +0000
Message-ID: <324426.rc1699368783@nixpkgs.nixlore.dev>
In-Reply-To: <324426.rc1699126247@nixpkgs.nixlore.dev>
References: <324426@nixpkgs.nixlore.dev> <324426.rc1699126247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324426#discussion_r1699368783
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md

> The question for backporting is what are the interfaces we're changing (we're changing some priorities), how we justify that, and whom do we affect.

The most significant change would be the priorities of each source to form the PATH. Other interface changes (adding the `systemBinPaths` arguments and `programs.singularity.systemBinPaths` NixOS module option) are backward compatible.

The compatibility layer for the `newuidmapPath` and `newgidmapPath` arguments is explained above. As for the NixOS module, `programs.singularity.enableFakeroot` no longer has the effect of setting `newuidmapPath` and `newgidmapPath`, as `"/run/wrappers/bin" is added to `programs.singularity.systemBinPaths` by default, making `--fakeroot` support available.

> whom do we affect

I could think of an edge case that an upset user wants only the `newuidmap` and `newgidmap` with the SUID bit set to be exposed to Apptainer/SingularityCE but not the whole `/run/wrappers/bin` or system-wide FHS PATH. Still, it doesn't sound reasonably practical to persuade such a level of isolation while sacrificing the functionality of Apptainer/SingularityCE.
