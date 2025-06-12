From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-rime: ensure 'default.yaml' exists to prevent startup issues
Date: Thu, 12 Jun 2025 10:24:32 +0000
Message-ID: <416105.patch.4b2b576b0efd@nixpkgs.nixlore.dev>
In-Reply-To: <416105@nixpkgs.nixlore.dev>
References: <416105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416105/commits/4b2b576b0efd28e9f8535119760cbd8dc9bac5bd
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some Rime schemas, such as `rime-wanxiang`, avoid conflicts with `rime-data` by renaming
their own `default.yaml` to a different name (e.g., `*_suggestion.yaml`) during packaging.
This enables users to selectively import them via patches.

However, if a user installs only this package without `rime-data`, Rime fails to start
because `default.yaml` is missing.

To prevent this issue, we ensure `default.yaml` is present in `postBuild` of `symlinkJoin`.
---
 pkgs/tools/inputmethods/fcitx5/fcitx5-rime.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-rime.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-rime.nix
index d6c7eda599a4..323cf54a0ff4 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-rime.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-rime.nix
@@ -43,7 +43,12 @@ stdenv.mkDerivation rec {
   rimeDataDrv = symlinkJoin {
     name = "fcitx5-rime-data";
     paths = rimeDataPkgs;
-    postBuild = "mkdir -p $out/share/rime-data";
+    postBuild = ''
+      mkdir -p $out/share/rime-data
+
+      # Ensure default.yaml exists
+      [ -e "$out/share/rime-data/default.yaml" ] || touch "$out/share/rime-data/default.yaml"
+    '';
   };
 
   postInstall = ''
