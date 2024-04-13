From: "mrmagic223325" <mrmagic223325@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to compile Ada code with Alire and GPRbuild
Date: Sat, 13 Apr 2024 22:29:28 +0000
Message-ID: <303886.c2053780103@nixpkgs.nixlore.dev>
In-Reply-To: <303886@nixpkgs.nixlore.dev>
References: <303886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303886#issuecomment-2053780103
X-GitHub-Login: mrmagic223325
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you try reproducing these issues with just `gprbuild`? Also make sure to pass `-v` for a bit more information.

src/hello.adb
```ada
procedure Hello is
begin
    null;
end Hello;
```
and
hello.gpr
```ada
project Hello is
    for Source_Dirs use ("src");
    for Main use ("main.adb");
end Hello;
```
still fail to compile (`gprbuild -v -P hello.gpr`) with this error:
```
==============Messages for file: /home/fedora/Programming/Ada/hello/hello.gpr
     1. project Hello is
                |
        >>> no compiler for language "Ada", cannot compile "main.adb"
gprbuild: *** compilation phase failed
```
which doesn't happen anymore after selecting available compilers with `gprconfig` but leads to a new error:
```
==============Messages for file: /home/fedora/Programming/Ada/hello/hello.gpr
     1. project Hello is
                |
        >>> warning: there are no sources of language "C" in this project

     3.     for Main use ("main.adb");
                          |
        >>> "main.adb" is not a source of project "hello"
gprbuild: problems with main sources
```
I am a complete beginner with Ada or any tools relating to it so I don't know whether this is an actual problem with the package or me not using the tools correctly.
