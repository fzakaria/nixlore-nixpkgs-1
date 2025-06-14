From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ruby pkgs: Source locally installed gems is ignoring because it is missing extensions
Date: Sat, 14 Jun 2025 17:23:04 +0000
Message-ID: <416743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416743
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

https://github.com/NixOS/nixpkgs/issues/400243 was specifically to fix `pkgs.lolcat`. This seems to effect other packages like against master aacfc645dc2aa94f3ad60a3dcd5415024b280374:

- terraspace
- timetrap
- puppet
- licensed
> I suspect there are others. I was focusing on anything with a `gemset.nix` and default `ruby`.

Warning output from `terraspace`:
```
$ nix run github:nixos/nixpkgs/aacfc645dc2aa94f3ad60a3dcd5415024b280374#terraspace -- -h
Source locally installed gems is ignoring #<Bundler::StubSpecification name=rbs version=3.4.0 platform=ruby> bec
ause it is missing extensions
Source locally installed gems is ignoring #<Bundler::StubSpecification name=racc version=1.7.3 platform=ruby> be
cause it is missing extensions
Source locally installed gems is ignoring #<Bundler::StubSpecification name=debug version=1.9.2 platform=ruby> b
ecause it is missing extensions
Usage: terraspace COMMAND [args]

The available commands are listed below.
The primary workflow commands are given first, followed by
less common or more advanced commands.

Main Commands:
...
```
Moving from `ruby` (currently 3.3) to `ruby_3_4` seems to resolve the warnings without any changes to gems or bundler. See https://github.com/NixOS/nixpkgs/pull/416427 Ive confirmed this working for `terraspace` too:
```
diff --git a/pkgs/by-name/te/terraspace/package.nix b/pkgs/by-name/te/terraspace/package.nix
index b849f4b10665..38f19beab67d 100644
--- a/pkgs/by-name/te/terraspace/package.nix
+++ b/pkgs/by-name/te/terraspace/package.nix
@@ -5,10 +5,11 @@
   bundlerUpdateScript,
   makeWrapper,
   ruby,
+  ruby_3_4,
 }:
 let
   rubyEnv = bundlerEnv {
-    inherit ruby;
+    ruby = ruby_3_4;
     name = "terraspace";
     gemdir = ./.;
   };
```
## Expected behaviour

no warnings for these packages

---
GitHub: https://github.com/NixOS/nixpkgs/issues/416743
