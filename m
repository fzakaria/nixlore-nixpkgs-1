From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add __toString tag to top-level attrset
Date: Thu, 11 Jul 2024 09:23:12 +0000
Message-ID: <326266.patch.d4fb7d76c8b9@nixpkgs.nixlore.dev>
In-Reply-To: <326266@nixpkgs.nixlore.dev>
References: <326266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326266/commits/d4fb7d76c8b9b3e4c0dc24ba8eb469f1b0f35e50
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a hint for reducing the representation of the nixpkgs to a
simple string. This is for the benefit of evaluators that will
eagerly convert lazy attrsets to string literals when they
encounter a __toString function. This is similar to how attrsets
with outPath are handled during normal evaluation.
---
 pkgs/top-level/all-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 854808bbd864..c648eeb08560 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26,6 +26,9 @@ with pkgs;
   # all-packages.nix)
   _type = "pkgs";
 
+  # Hint for representing the full attrset as a simple string.
+  __toString = _: "Nix Packages collection";
+
   # A stdenv capable of building 32-bit binaries.
   # On x86_64-linux, it uses GCC compiled with multilib support; on i686-linux,
   # it's just the plain stdenv.
