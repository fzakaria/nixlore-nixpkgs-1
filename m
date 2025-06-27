From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lp_solve: fix cross-compilation
Date: Fri, 27 Jun 2025 02:17:08 +0000
Message-ID: <419322.c3011132674@nixpkgs.nixlore.dev>
In-Reply-To: <419322@nixpkgs.nixlore.dev>
References: <419322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419322#issuecomment-3011132674
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Btw, I have some concerns about having to launch an emulator during build time. Is it a good approach in general? And would `x86_64-linux` > `x86_64-linux` non-cross build launch it?
```sh
$ nix eval --impure --expr 'with import <nixpkgs> {}; stdenv.hostPlatform.emulator buildPackages'
"/nix/store/wjq0dhc78n818mmcl7lg7da64ds3iai3-exec/bin/exec"
```
when the buildPlatform can natively execute the hostPlatform then the "emulator" just `exec`'s its command. it's a fine thing to do.

> Also, is it okay to declare and export env variables like I did? How idiomatic is it? I've seen [makeFlags](https://nixos.org/manual/nixpkgs/stable/#var-stdenv-makeFlags), but it only works with Make.

for this specific case, you can use `replaceVars`, like [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pulsectl/default.nix#L25)
