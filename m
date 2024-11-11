From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwndbg: use pwntools beta version
Date: Mon, 11 Nov 2024 11:55:31 +0000
Message-ID: <354749.rc1836558185@nixpkgs.nixlore.dev>
In-Reply-To: <354749.rc1836141427@nixpkgs.nixlore.dev>
References: <354749@nixpkgs.nixlore.dev> <354749.rc1836141427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354749#discussion_r1836558185
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwndbg/default.nix b/pkgs/development/python-modules/pwndbg/default.nix
> @@ -41,7 +54,7 @@ buildPythonPackage rec {
>      future
>      ipython
>      psutil
> -    pwntools
> +    pwntools-beta

Pwndbg (sometimes) must be in sync with strict version of:
- capstone (core)
- unicorn (core)
- pwntools (core)
- gdb-pt-dump (core for qemu-system debugging)
^ Therese are the "core", that pwndbg work properly 

Sometime upstream library make breaking change or is buggy then in pwndbg we lock in strict version.
Nixpkgs 'global world' approach makes it a bit difficult to get the project working properly. (if pwndbg would have great tests then fine)
Result of out-of-sync - people are complaining to pwndbg and reporting downstream bugs (eg. nixpkgs world bugs, archlinux world bugs) 

Eg. for pwndbg 2024.08.28:
nixpkgs has version `capstone = "5.0.1"`
pwndbg has strict version `capstone = "5.0.2" (Newer versions of capstone break tests)`
