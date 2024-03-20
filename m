From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: envsubst segfaults on startup
Date: Wed, 20 Mar 2024 06:41:12 +0000
Message-ID: <297339.c2008739813@nixpkgs.nixlore.dev>
In-Reply-To: <297339@nixpkgs.nixlore.dev>
References: <297339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297339#issuecomment-2008739813
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this on x86_64-linux for the commit you've bisected nor on 30bbf09a961aa1f9a96536fec438f8e37c3e34be.
On both commits I get the following path:
```
$ nix-build -A envsubst
/nix/store/cr7yw91iin64frbwaa8mq9j97b5y84lx-envsubst-1.4.2
```
which was build with Go 1.21.8:
```sh
$ nix run .#go -- version result/bin/envsubst 
result/bin/envsubst: go1.21.8
```
and does not panic when invoked:
```sh
$ ./result/bin/envsubst 
Usage: envsubst [options...] <input>
Options:
  -i         Specify file input, otherwise use last argument as input file.
             If no input file is specified, read from stdin.
  -o         Specify file output. If none is specified, write to stdout.
  -no-digit  Do not replace variables starting with a digit. e.g. $1 and ${1}
  -no-unset  Fail if a variable is not set.
  -no-empty  Fail if a variable is set but empty.
  -fail-fast Fail on first error otherwise display all failures if restrictions are set.
```
What is your platform?

Also, please provide the full error output.
