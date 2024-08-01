From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.05] apptainer, singularity: precede system-level bin paths in `defaultPath` and fix `singularity` image running
Date: Thu, 01 Aug 2024 03:31:49 +0000
Message-ID: <324426.rc1699353236@nixpkgs.nixlore.dev>
In-Reply-To: <324426.rc1664867345@nixpkgs.nixlore.dev>
References: <324426@nixpkgs.nixlore.dev> <324426.rc1664867345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324426#discussion_r1699353236
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -224,6 +224,19 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - `appimageTools.wrapAppImage` now creates the binary at `$out/bin/${pname}` rather than `$out/bin/${pname}-${version}`, which will break downstream workarounds.
>  
> +- `apptainer` and `singularity` now prioritize system-wide `PATH` over those constructed from dependent packages when searching for third-party utilities. The `PATH` to search for third-party utilities, known as `defaultPath` inside Apptainer/Singularity source code, is now constructed from the following sources, ordered by their precedence:

> but I'm still dizzy as to why FHS isn't the last priority

That's indeed an unusual design choice for Nix packages.

As Apptainer and SingularityCE rely more and more on system-level utilities and even the ones with SUID bit set, it becomes much easier to utilize them from the environment instead of inventing more arguments like `newuidmapPath` and `newgidmapPath` that unprivileged users need to override to get Apptainer/SingularityCE to function correctly.
