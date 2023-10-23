From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "stack smashing detected" since recent 23.05 upstream change when entering nix-shell with buildFHSUserEnv
Date: Mon, 23 Oct 2023 22:18:37 +0000
Message-ID: <262080.c1776110817@nixpkgs.nixlore.dev>
In-Reply-To: <262080@nixpkgs.nixlore.dev>
References: <262080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262080#issuecomment-1776110817
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started seeing this today in my `buildFHSUserEnv` shells also. Just an empty environment is enough to see the "stack smashing detected". Here is a minimal shell.nix to reproduce (I use a version of this shell.nix with extra packages and hacks, to compile buildroot packages):
```
let
  pkgs = import <nixpkgs> { };
in (pkgs.buildFHSUserEnv {
  name = "issue-262080-repro";
}).env
```
Previous behaviour (good):
```
$ nix-shell shell-test.nix

[dan@host:~/src/buildroot]$
```
New behaviour (bad):
```
$ nix-shell shell-test.nix
*** stack smashing detected ***: terminated

[dan@host:~/src/buildroot]$ 
```
I'm not sure what exactly is crashing with the stack smashing error, I assume it's just some program being executed inside the various shell startup scripts for `buildFHSUserEnv`.

The regression range is 32dcb45f66c0487e92db8303a798ebc548cadedc..5550a85a087c04ddcace7f892b0bdc9d8bb080c8 on nixos-23.05. I'm bisecting now but it's taking some time to build everything from source on some commits.
