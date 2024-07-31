From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.05] apptainer, singularity: precede system-level bin paths in `defaultPath` and fix `singularity` image running
Date: Wed, 31 Jul 2024 22:02:40 +0000
Message-ID: <324426.rc1699153190@nixpkgs.nixlore.dev>
In-Reply-To: <324426.rc1699126247@nixpkgs.nixlore.dev>
References: <324426@nixpkgs.nixlore.dev> <324426.rc1699126247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324426#discussion_r1699153190
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md

> Is it reasonable to assume these two packages would only be actively used on NixOS? Because in FHS distributions they probably have their own...

We reverse the priority of FHS system-level PATH and `makeBinPath`-generated PATH, preceding the FHS one. This is based on the assumption that `apptainer` and `singularity` will be used often in FHS distributions.

To reserve room of customization, we define the `systemBinPaths` argument in the `override` interface, the PATH it constructed will precede the above two. The non-empty default value `[ "/run/wrappers/bin" ]` is to make the package usable in NixOS without overriding.
