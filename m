From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: 'When'
Date: Tue, 14 Nov 2023 15:46:18 +0000
Message-ID: <267474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267474
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

When is an extremely simple personal calendar program, aimed at the Unix geek who wants something minimalistic. It can keep track of things you need to do on particular dates. There are a lot of calendar and "personal information manager" programs out there, so what reasons are there to use When?

- It's a very short and simple program, so you can easily tinker with it yourself.
- It doesn't depend on any libraries, so it's easy to install. You should be able to install it on any system where Perl is available, even if you don't have privileges for installing libraries.
- Its file format is a simple text file, which you can edit in your favorite editor.

**Metadata**

* homepage URL: https://www.lightandmatter.com/when/when.html
* source URL: https://bitbucket.org/ben-crowell/when/src/master/
* license: GPL
* platforms: Linux

I have already made a .nix file in order to build this package on NixOS, however I am posting it here to make sure there are no issues with it since it is my first time writing a .nix file for this purpose.
```
{ lib ? pkgs.lib, pkgs ? import <nixpkgs> {} }:

with pkgs; stdenv.mkDerivation rec {
 pname   = "when";
 version = "1.1.46";

 src = pkgs.fetchgit {
   rev    = "a57ccbd"; 
   url    = "https://bitbucket.org/ben-crowell/when.git";
   sha256 = "uNIU4tsoJBBPj+2rYVvXl+D5f/GB80ox6s2MgxjuJa4=";
 };

 buildInputs = [ pkgs.perl ];
 makeFlags   = [ "PREFIX=$(out)" ];
 installPhase = "
   mkdir -p $out/bin
   mkdir -p $out/share/man/man1
   install -m 755 when $out/bin/
   pod2man $out/bin/when $out/share/man/man1/when.1
 ";

 meta = with lib; {
   license     = licenses.gpl3;
   platforms   = platforms.linux;
   maintainers = with maintainers; [ Benjamin Crowell ];
   homepage    = "https://www.lightandmatter.com/when/when.html";
   description = "When is an extremely simple personal calendar program";
 };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267474
