From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: efivar
Date: Sat, 21 Jun 2025 14:48:54 +0000
Message-ID: <388309.c2993618316@nixpkgs.nixlore.dev>
In-Reply-To: <388309@nixpkgs.nixlore.dev>
References: <388309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388309#issuecomment-2993618316
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Light at the end of the tunnel

As already known, an attempt to build a NixOS 9ba04bda9249d5d5e5238303c9755de5a49a79c5 i686 ISO

```patch
--- nixos/modules/installer/cd-dvd/installation-cd-minimal.nix
+++ nixos/modules/installer/cd-dvd/installation-cd-minimal-i686.nix
@@ -20,2 +20,4 @@
   isoImage.edition = lib.mkOverride 500 "minimal";
+
+  nixpkgs.hostPlatform.system = "i686-linux";
 }
```

leads to an error as in the OP, hours after one starts nix-build. Marking efivar as broken

```patch
--- a/pkgs/by-name/ef/efivar/package.nix
+++ b/pkgs/by-name/ef/efivar/package.nix
@@ -49,2 +49,3 @@ stdenv.mkDerivation rec {
     license = licenses.lgpl21Only;
+    broken = true;
   };
```

or even removing nixos/modules/profiles/base.nix doesn't help, but at least it fails nix-build immediately if efivar is involved, accelerating getting rid of it:

```patch
--- a/nixos/modules/profiles/base.nix
+++ b/nixos/modules/profiles/base.nix
@@ -17,4 +17,2 @@
     pkgs.ms-sys # for writing Microsoft boot sectors / MBRs
-    pkgs.efibootmgr
-    pkgs.efivar
     pkgs.parted
```

The latter started building – wish me luck (again)!
