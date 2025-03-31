From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter: readd package_config.json
Date: Mon, 31 Mar 2025 11:45:44 +0000
Message-ID: <394888.patch.d50372811d7a@nixpkgs.nixlore.dev>
In-Reply-To: <394888@nixpkgs.nixlore.dev>
References: <394888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394888/commits/d50372811d7a9952a60d222ca050cadc751a5c15
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/flutter.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index 36052e7b163a..09ef3d980c29 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -103,6 +103,12 @@ let
       echo "$(git rev-parse HEAD)" > bin/cache/flutter_tools.stamp
       ln -s '${flutterTools}/share/flutter_tools.snapshot' bin/cache/flutter_tools.snapshot
 
+      # Some of flutter_tools's dependencies contain static assets. The
+      # application attempts to read its own package_config.json to find these
+      # assets at runtime.
+      mkdir -p packages/flutter_tools/.dart_tool
+      ln -s '${flutterTools.pubcache}/package_config.json' packages/flutter_tools/.dart_tool/package_config.json
+
       echo -n "${version}" > version
       cat <<EOF > bin/cache/flutter.version.json
       {
