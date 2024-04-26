From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apptainer, singularity: refactor defaultPath substitution
Date: Fri, 26 Apr 2024 16:56:38 +0000
Message-ID: <306716.c2079753657@nixpkgs.nixlore.dev>
In-Reply-To: <306716@nixpkgs.nixlore.dev>
References: <306716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306716#issuecomment-2079753657
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you.
> 
> > although I lack knowledge to properly understand those changes.
> 
> It goes quite deep into the implementation detail of Apptainer/Singularity.
> 
> IIUC, Apptainer/Singularity relies heavily on third-party commands instead library functions. One can think of it as a shell application (although written in Go) that builds and runs SquashFS images.
> 
> Inside the upstream sources, there exist hard-coded `PATH` variables known as `defaultPath` or `DefaultPath`. The values are FHS system-level bin paths. The purpose is to get command executables from places only sysadmins can touch, ensuring that Apptainer/Singularity won't accidentally run malicious third-parly executables placed by unprivileged users (as root or with the SUID-bit-set runner).
> 
> For obvious reasons, we need to patch those `defaultPath`s, or Apptainer/Singularity won't work as expected.
> 
> Apptainer:
> 
>     * defaultPath: https://github.com/search?q=repo%3Aapptainer%2Fapptainer%20defaultPath&type=code
> 
>     * findBin: https://github.com/apptainer/apptainer/blob/a5eb75435672593edb3a4691fd310b99796453c4/internal/pkg/util/bin/bin.go#L20
> 
> 
> SingularityCE:
> 
>     * https://github.com/search?q=repo%3Asylabs%2Fsingularity%20defaultPath&type=code
> 
>     * https://github.com/sylabs/singularity/blob/e0050f087c6e0cfc984ba67b8aa6fafbfa3e53a6/internal/pkg/util/bin/bin.go#L14

Thanks for this detailed explanation !
