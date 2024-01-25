From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {mpich,openmpi}: optionally link against slurm's libpmi2
Date: Thu, 25 Jan 2024 15:20:37 +0000
Message-ID: <283071.rc1466532364@nixpkgs.nixlore.dev>
In-Reply-To: <283071.patch.1dbe55c93fe9@nixpkgs.nixlore.dev>
References: <283071@nixpkgs.nixlore.dev> <283071.patch.1dbe55c93fe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283071#discussion_r1466532364
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix

Huh


```
configure: WARNING: --with-cuda was specified, but dlopen support is disabled.
configure: WARNING: You must reconfigure Open MPI with dlopen ("dl") support.
configure: error: Cannot continue.
```

I think openmpi ignores the autoconf-style options too. Seems like we should `--enable-cuda=yes` instead...
