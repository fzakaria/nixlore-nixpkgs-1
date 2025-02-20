From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] dconf: mark unsupported on static
Date: Thu, 20 Feb 2025 03:44:59 +0000
Message-ID: <383547.patch.2e1dc0c97960@nixpkgs.nixlore.dev>
In-Reply-To: <383547@nixpkgs.nixlore.dev>
References: <383547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383547/commits/2e1dc0c979600d269690483fd53e73737c089490
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dconf/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/dc/dconf/package.nix b/pkgs/by-name/dc/dconf/package.nix
index e98add24382e..0984e2d5eed3 100644
--- a/pkgs/by-name/dc/dconf/package.nix
+++ b/pkgs/by-name/dc/dconf/package.nix
@@ -97,6 +97,10 @@ stdenv.mkDerivation rec {
     homepage = "https://gitlab.gnome.org/GNOME/dconf";
     license = licenses.lgpl21Plus;
     platforms = platforms.unix;
+    badPlatforms = [
+      # Mandatory libdconfsettings shared library.
+      lib.systems.inspect.platformPatterns.isStatic
+    ];
     maintainers = teams.gnome.members;
     mainProgram = "dconf";
   };
