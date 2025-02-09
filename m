From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] dconf: mark unsupported on static
Date: Sun, 09 Feb 2025 10:52:57 +0000
Message-ID: <380595.patch.07ec49119d48@nixpkgs.nixlore.dev>
In-Reply-To: <380595@nixpkgs.nixlore.dev>
References: <380595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380595/commits/07ec49119d4825573fb14c2ed39476ba2afb872c
X-GitHub-Login: alyssais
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
