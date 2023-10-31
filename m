From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: enable multithreading for `xz` decompression
Date: Tue, 31 Oct 2023 16:08:30 +0000
Message-ID: <263446.c1787531493@nixpkgs.nixlore.dev>
In-Reply-To: <263446@nixpkgs.nixlore.dev>
References: <263446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263446#issuecomment-1787531493
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `xz` was the program writing all the extracted files to disk then i would think twice about this change, but since it streams the decompressed tarball into `tar` we know that it can't in any way change the order of files and directories to create, since it must be agnostic to the kind of data it is decompressing.

Verified that busybox does not concider `XZ_OPT`
```
$ nix shell  nixpkgs#busybox -c xz --threads=2
xz: unrecognized option '--threads=2'
BusyBox v1.36.1 () multi-call binary.
...
$ nix shell  nixpkgs#busybox -c env XZ_OPT="--threads=2" xz 
BusyBox v1.36.1 () multi-call binary.
...
```
`$ rg "XZ_OPT"`
![image](https://github.com/NixOS/nixpkgs/assets/140964/f02239eb-46ba-4927-a48c-d92f7e0a6813)

The only issue i can see is if in the future busybox decides to implement this. Maybe add an assertion / test?
