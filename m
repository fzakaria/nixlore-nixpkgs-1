From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: aacgain: autoreconf: error: 'configure.ac' is required
Date: Wed, 13 Dec 2023 22:35:40 +0000
Message-ID: <273907.c1854804277@nixpkgs.nixlore.dev>
In-Reply-To: <273907@nixpkgs.nixlore.dev>
References: <273907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273907#issuecomment-1854804277
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here: output of nix-shell -p nix-info --run "nix-info -m" :
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.5, NixOS, 24.05 (Uakari), 24.05.20231209.666fc80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
Using following input in my /etc/nixos/flake.nix:
inputs.nixpkgs.url = "https://flakehub.com/f/NixOS/nixpkgs/0.1.0.tar.gz";

```
nix log /nix/store/lkkpqfx0vqihnnfjwdnxqwrb0z68p61y-aacgain-2.0.0.drv |grep configure.ac
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/lkkpqfx0vqihnnfjwdnxqwrb0z68p61y-aacgain-2.0.0.drv^*'
autoreconf: error: 'configure.ac' is required
libtoolize: Consider adding 'AC_CONFIG_MACRO_DIRS([m4])' to configure.ac,
configure.ac:83: warning: The macro `AC_PROG_LIBTOOL' is obsolete.
configure.ac:83: You should run autoupdate.
configure.ac:83: the top level
configure.ac:229: warning: The macro `AC_TRY_COMPILE' is obsolete.
configure.ac:229: You should run autoupdate.
configure.ac:229: the top level
configure.ac:83: installing 'autoaux/compile'


```
