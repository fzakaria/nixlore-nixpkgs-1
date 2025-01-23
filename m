From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages.bolt: add experimental bolt hook
Date: Thu, 23 Jan 2025 22:30:00 +0000
Message-ID: <375435.rc1927771378@nixpkgs.nixlore.dev>
In-Reply-To: <375435.rc1927760292@nixpkgs.nixlore.dev>
References: <375435@nixpkgs.nixlore.dev> <375435.rc1927760292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375435#discussion_r1927771378
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/bolt/setup-hook.sh.in b/pkgs/development/compilers/llvm/common/bolt/setup-hook.sh.in
> @@ -0,0 +1,16 @@
> [...]
> +
> +function boltFixupPhase {
> +  local i
> +  while IFS= read -r -d $'\0' i; do
> +    if ! isELF "$i"; then continue; fi
> +    if ! @readelf@ --program-headers "$i" | grep -q LOAD; then continue; fi
> +
> +    llvm-bolt "$i" -o $(dirname "$i")/.bolt-$(basename "$i") "${boltFlags[@]-}"

One problem with profile data is that it has a habit of being non-determinstic. For example, even if you collect profile data through a determistic mechanism, and run it on a workload which is functionally determinstic (such as clang), what controls the bits of the profile is the control flow repeatability inside the workload. See for example the discussion of applying PGO to clang. https://discourse.llvm.org/t/pgo-profile-reproducibility/82861/6.

It is possible to get around this problem to produce a repeatable profile by collecting multiple profiles and figuring out what is common between them (and then making a script that eliminates the non-common parts from the profile), but it is likely quite a bit of effort to make it happen. In particular if things like 'what inode does this include directory have' factor into the computation; since that is something that will vary from one machine to another.
