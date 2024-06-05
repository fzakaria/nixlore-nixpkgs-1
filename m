From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnulib: Fix path to perl in prefix-gnulib-mk
Date: Wed, 05 Jun 2024 19:44:31 +0000
Message-ID: <274161.c2150829268@nixpkgs.nixlore.dev>
In-Reply-To: <274161@nixpkgs.nixlore.dev>
References: <274161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274161#issuecomment-2150829268
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It expands to `${lib.getBin drv}/bin/${drv.meta.mainProgram}`
```
$ nix repl '<nixpkgs>'
Added 19880 variables.
nix-repl> lib.getBin hello
«derivation /nix/store/i6mny38n5j529m24sgnwl7jipishjmzb-hello-2.12.1.drv»
nix-repl> lib.getExe hello 
"/nix/store/fchfx8ykh12d0f8bq0yi3k80mcz7n250-hello-2.12.1/bin/hello"
```
I tried running the one currently in master, and it waits on stdin
```
$ $(nix build nixpkgs#gnulib --print-out-paths)/build-aux/update-copyright
-i used with no filenames on the command line, reading from STDIN.
^D
-: warning: copyright statement not found
```
