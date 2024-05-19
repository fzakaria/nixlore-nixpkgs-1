From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apptainer, singularity: refactor defaultPath substitution
Date: Sun, 19 May 2024 15:38:05 +0000
Message-ID: <306716.rc1606056246@nixpkgs.nixlore.dev>
In-Reply-To: <306716.patch.2ab024029523@nixpkgs.nixlore.dev>
References: <306716@nixpkgs.nixlore.dev> <306716.patch.2ab024029523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306716#discussion_r1606056246
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -44,6 +44,7 @@ in
>    gpgme,
>    libseccomp,
>    libuuid,
> +  mount,

Hmm, I just checked my local system and apparently I've been using `mount` from a security wrapper rather than from the store:

```
❯ which mount | xargs readlink -f
/run/wrappers/wrappers.VdfFiNgLp3/mount
```
