From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apptainer, singularity: refactor defaultPath substitution
Date: Fri, 24 May 2024 08:58:23 +0000
Message-ID: <306716.rc1613125364@nixpkgs.nixlore.dev>
In-Reply-To: <306716.rc1606056246@nixpkgs.nixlore.dev>
References: <306716@nixpkgs.nixlore.dev> <306716.rc1606056246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306716#discussion_r1613125364
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -44,6 +44,7 @@ in
>    gpgme,
>    libseccomp,
>    libuuid,
> +  mount,

According to [a StackExchange answer](https://unix.stackexchange.com/questions/107500/why-does-mount-have-the-suid-bit-set/107504#107504), the SUID bit set on the `mount` binary allows unprivileged users to mount/unmount some `/etc/fstab` entries with `user`/`group` options specified. However, I think that's not how it is used in Apptainer and SingularityCE.

After #306730, the precedence of `${mount}/bin/mount` will be lower that the system-wide `mount`.
