From: "Adam House" <hi@adamhouse.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] litterbox: init at 1.9
Date: Fri, 01 Dec 2023 19:21:19 +0000
Message-ID: <271512.patch.2f74aa95a7b6@nixpkgs.nixlore.dev>
In-Reply-To: <271512@nixpkgs.nixlore.dev>
References: <271512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271512/commits/2f74aa95a7b6fc378765fdd28223fa64aa6fdcb1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5c2dd96da8dcb2c5604364dfa11774b184f01b35)
---
 pkgs/by-name/li/litterbox/package.nix | 28 +++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/li/litterbox/package.nix

diff --git a/pkgs/by-name/li/litterbox/package.nix b/pkgs/by-name/li/litterbox/package.nix
new file mode 100644
index 000000000000..dcf6a3d0d125
--- /dev/null
+++ b/pkgs/by-name/li/litterbox/package.nix
@@ -0,0 +1,28 @@
+{ lib, stdenv, libressl, fetchzip, pkg-config, sqlite }:
+
+stdenv.mkDerivation rec {
+  pname = "litterbox";
+  version = "1.9";
+
+  src = fetchzip {
+    url = "https://git.causal.agency/litterbox/snapshot/litterbox-${version}.tar.gz";
+    hash = "sha256-w4qW7J5CKm+hXHsNNbl9roBslHD14JOe0Nj5WntETqM=";
+  };
+
+  buildInputs = [ libressl sqlite ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  strictDeps = true;
+
+  buildFlags = [ "all" ];
+
+  meta = with lib; {
+    description = "Simple TLS-only IRC logger";
+    homepage = "https://code.causal.agency/june/litterbox";
+    license = licenses.gpl3Plus;
+    mainProgram = "litterbox";
+    maintainers = with maintainers; [ ajwhouse ];
+    platforms = platforms.linux;
+  };
+}
