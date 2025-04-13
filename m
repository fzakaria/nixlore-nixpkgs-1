From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reduce stub-ld build time closure
Date: Sun, 13 Apr 2025 15:12:48 +0000
Message-ID: <373776.c2799991523@nixpkgs.nixlore.dev>
In-Reply-To: <373776@nixpkgs.nixlore.dev>
References: <373776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373776#issuecomment-2799991523
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes `unstable-small` channel depend on i686 builds.

Note that the whole point of the -small channels is to get security issues out as fast as possible (like e.g. at this very moment) &ndash; and this makes us wait for a couple more platforms to complete the whole bootstrap.

Test e.g. by
```diff
--- a/pkgs/stdenv/default.nix
+++ b/pkgs/stdenv/default.nix
@@ -16,4 +16,6 @@
 }@args:
 
+assert localSystem.isx86_64;
+
 let
   # The native (i.e., impure) build environment.  This one uses the
```
and `nix build -f. nixosTests.php.fpm --dry-run --show-trace`
