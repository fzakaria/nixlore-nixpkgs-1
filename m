From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: systemd hardening in NixOS
Date: Sun, 02 Feb 2025 21:04:59 +0000
Message-ID: <377827.c2629554793@nixpkgs.nixlore.dev>
In-Reply-To: <377827@nixpkgs.nixlore.dev>
References: <377827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377827#issuecomment-2629554793
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, if you intend to push a large scale effort to generalize systemd hardening, can we agree on some guidelines like discouraging SystemCallFilter ? it is very very error prone. A quick search suggests it has caused countless issues:
> 
>     * [nixos.matrix-appservice-irc: systemd hardening breaks ExecStartPre script #273929](https://github.com/NixOS/nixpkgs/issues/273929)
> 
>     * [nixos.photoprism: Rotating images fails. #249120](https://github.com/NixOS/nixpkgs/issues/249120)
> 
>     * [Grafana (with protocol = socket) dies after a few seconds #207824](https://github.com/NixOS/nixpkgs/issues/207824)
> 
>     * [botamusique: too strict systemd hardening #205702](https://github.com/NixOS/nixpkgs/issues/205702)
> 
>     * [sourcehut: go binaries (metasrht-api etc.) crash #199778](https://github.com/NixOS/nixpkgs/issues/199778)
> 
>     * [nixos/paperless-ng: Unable to consume documents when classification model is present #164615](https://github.com/NixOS/nixpkgs/issues/164615)
> 
>     * [github-runner: systemd hardening too restrictive #181573](https://github.com/NixOS/nixpkgs/issues/181573)
> 
>     * [Go 1.19 binaries that use `@resources` SystemCallFilter crashing on startup due to SECCOMP failure #197443](https://github.com/NixOS/nixpkgs/issues/197443)
> 
>     * [gitea startup is broken #74849](https://github.com/NixOS/nixpkgs/issues/74849)
> 
>     * [Gitea v1.17.3: "159 bad syscall" when running systemd pre-exec script #199234](https://github.com/NixOS/nixpkgs/issues/199234)
> 
>     * [logrotate: Crashes #345602](https://github.com/NixOS/nixpkgs/issues/345602)
> 
> 
> [#197443](https://github.com/NixOS/nixpkgs/issues/197443) is interesting: the value of SystemCallFilter was correct until a go update, and it broke. It seems very challenging to determine the correct value for SystemCallFilter.
> 
> There may be other frequently problematic options, but I mostly noticed this with systemcallfilter.

I very much disagree with this take. Yes, hardening *will* break stuff by accident. Either at introduction, or at some random update. But i don't think we should compromise on security for convenience here, if fixing these things is trivial.

You might persuade me to limit system call filters to groups (`@system-service`, `@mount`, `@privileged`), but not doing system call filters at all is a dangerous limitation.

That being said: the breakage should be obvious. Hence it makes sense to set `SystemCallErrorNumber` when doing system call filtering, as is proposed in https://github.com/NixOS/nixpkgs/pull/377958/files#diff-4d95b0a47116c34d3f39bfa6a87e2dc776bb8007858ae4fee861f605dbf61edaR109

Keep in mind: any update of a package that adds systemcalls is changing ABI and shouldn't really make it to stable in the first place. And any update to the hardening is *potentially* breaking and shouldn't make it to backports. So realistically, this should only ever affect unstable, and ideally the failures should be made loud. But compromising here is not really an option imo.
