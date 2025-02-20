From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powwow: init at 1.2.23
Date: Thu, 20 Feb 2025 00:47:36 +0000
Message-ID: <383522.patch.13d6a447dcc0@nixpkgs.nixlore.dev>
In-Reply-To: <383522@nixpkgs.nixlore.dev>
References: <383522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383522/commits/13d6a447dcc09a16a207f8477c765b6ebc24bc80
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/po/powwow/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/po/powwow/package.nix

diff --git a/pkgs/by-name/po/powwow/package.nix b/pkgs/by-name/po/powwow/package.nix
new file mode 100644
index 000000000000..91e51b624028
--- /dev/null
+++ b/pkgs/by-name/po/powwow/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ncurses,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "powwow";
+  version = "1.2.23";
+
+  src = fetchurl {
+    url = "https://www.hoopajoo.net/static/projects/powwow-${finalAttrs.version}.tar.gz";
+    hash = "sha256-pnJu7zoEHcswJJo756pOBL9mF9jaQij0VYDcG5I0dPI=";
+  };
+
+  buildInputs = [
+    ncurses
+  ];
+
+  meta = {
+    description = "Multi-user Dungeon Client";
+    homepage = "https://www.hoopajoo.net/projects/powwow.html";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    mainProgram = "powwow";
+  };
+})
