From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] zenoh-plugin-webserver: init 1.1.0
Date: Fri, 13 Dec 2024 09:59:51 +0000
Message-ID: <364855.patch.6624a1922462@nixpkgs.nixlore.dev>
In-Reply-To: <364855@nixpkgs.nixlore.dev>
References: <364855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364855/commits/6624a19224620a5f3c1a3cddc81a5dc3cd88d95f
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ze/zenoh-plugin-webserver/package.nix     | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ze/zenoh-plugin-webserver/package.nix

diff --git a/pkgs/by-name/ze/zenoh-plugin-webserver/package.nix b/pkgs/by-name/ze/zenoh-plugin-webserver/package.nix
new file mode 100644
index 000000000000..551b9d048148
--- /dev/null
+++ b/pkgs/by-name/ze/zenoh-plugin-webserver/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "zenoh-plugin-webserver";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "eclipse-zenoh";
+    repo = "zenoh-plugin-webserver";
+    tag = version;
+    hash = "sha256-fdnag/IcGMZUti62y3rLMZ3lt42cd3SSa8kZFXVn6BQ=";
+  };
+
+  cargoHash = "sha256-YckyHArQG/mYmDdA2qt4Wmw7Agx/CItjIgajJD0O5WA=";
+
+  meta = {
+    description = "Implements an HTTP server mapping URLs to zenoh paths";
+    homepage = "https://github.com/eclipse-zenoh/zenoh-plugin-webserver";
+    license = with lib.licenses; [
+      epl20
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ markuskowa ];
+    platforms = lib.platforms.linux;
+  };
+}
