From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parallel-full: fix missing files
Date: Sat, 04 May 2024 06:44:49 +0000
Message-ID: <304018.c2094051605@nixpkgs.nixlore.dev>
In-Reply-To: <304018@nixpkgs.nixlore.dev>
References: <304018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304018#issuecomment-2094051605
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something doesn't look right:
```
[nix-shell:~/.cache/nixpkgs-review/pr-304018]$ ls -alh ./results/parallel-full/
total 387M
dr-xr-xr-x     4 root root      5 Dec 31  1969 .
drwxrwxr-t 52161 root nixbld 662K May  4 02:43 ..
dr-xr-xr-x     2 root root     22 Dec 31  1969 bin
lrwxrwxrwx     1 root root     61 Dec 31  1969 hsx8w57vggjjvhfmhyr3aslz3j6vvlp0-parallel-20240322 -> /nix/store/hsx8w57vggjjvhfmhyr3aslz3j6vvlp0-parallel-20240322
dr-xr-xr-x     4 root root      4 Dec 31  1969 share
```
As if something was symlinked with the store path hash.
