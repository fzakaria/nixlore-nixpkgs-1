From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pwndbg: 2022.12.19 -> 2024.02.14
Date: Sat, 06 Apr 2024 10:30:17 +0000
Message-ID: <302057.rc1554563695@nixpkgs.nixlore.dev>
In-Reply-To: <302057.patch.72fd7cc73739@nixpkgs.nixlore.dev>
References: <302057@nixpkgs.nixlore.dev> <302057.patch.72fd7cc73739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302057#discussion_r1554563695
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gdb-pt-dump/default.nix b/pkgs/development/python-modules/gdb-pt-dump/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "gdb-pt-dump";
> +  version = "0-unstable-2024-04-01";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "martinradev";
> +    repo = "gdb-pt-dump";
> +    rev = "50227bda0b6332e94027f811a15879588de6d5cb";

This version is incompatible with pwndbg `2024.02.14`. It will throw import error. 
When using with qemu - https://github.com/martinradev/gdb-pt-dump/issues/29
Use commit `89ea252f6efc5d75eacca16fc17ff8966a389690` 

or create patch like in this PR https://github.com/pwndbg/pwndbg/pull/2097/files#diff-ab70d059e0a6ccf28211f26220d4b4a174143af8b0e4adbbd033f43ed7f72b52R497
