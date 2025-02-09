From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] glib-networking: mark unsupported on static
Date: Sun, 09 Feb 2025 10:52:56 +0000
Message-ID: <380595.patch.32389999accb@nixpkgs.nixlore.dev>
In-Reply-To: <380595@nixpkgs.nixlore.dev>
References: <380595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380595/commits/32389999accb796990349096dece0f547328c1a7
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glib-networking/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gl/glib-networking/package.nix b/pkgs/by-name/gl/glib-networking/package.nix
index 3a05bbc47a20..21565b04d642 100644
--- a/pkgs/by-name/gl/glib-networking/package.nix
+++ b/pkgs/by-name/gl/glib-networking/package.nix
@@ -98,5 +98,9 @@ stdenv.mkDerivation rec {
     license = licenses.lgpl21Plus;
     maintainers = teams.gnome.members;
     platforms = platforms.unix;
+    badPlatforms = [
+      # GIO shared modules are mandatory.
+      lib.systems.inspect.platformPatterns.isStatic
+    ];
   };
 }
