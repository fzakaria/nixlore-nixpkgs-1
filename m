From: =?utf-8?q?Lo=C3=AFc_Reynier?= <loic@loicreynier.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] when-cli: init at 0.4.0
Date: Tue, 10 Sep 2024 08:00:46 +0000
Message-ID: <340949.patch.e7d5c84166f9@nixpkgs.nixlore.dev>
In-Reply-To: <340949@nixpkgs.nixlore.dev>
References: <340949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340949/commits/e7d5c84166f9814de252525091d701c30987a1bd
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Callum Leslie <github@cleslie.uk>
Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/wh/when-cli/package.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/wh/when-cli/package.nix

diff --git a/pkgs/by-name/wh/when-cli/package.nix b/pkgs/by-name/wh/when-cli/package.nix
new file mode 100644
index 000000000000..a15a99edf8e6
--- /dev/null
+++ b/pkgs/by-name/wh/when-cli/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchCrate,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "when-cli";
+  version = "0.4.0";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-LWssrLl2HKul24N3bJdf2ePqeR4PCROrTiVY5sqzB2M=";
+  };
+
+  cargoHash = "sha256-9emY0yhAKVzuk1Tlzi0kW8oR9jRqLdg8wbTcJMBrxMw=";
+
+  meta = {
+    description = "Command line tool for converting between timezones";
+    homepage = "https://github.com/mitsuhiko/when";
+    mainProgram = "when";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ loicreynier ];
+  };
+}
