From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] cynthion: init at 0.1.7
Date: Sun, 03 Nov 2024 14:17:53 +0000
Message-ID: <353392.patch.57fb63c9314c@nixpkgs.nixlore.dev>
In-Reply-To: <353392@nixpkgs.nixlore.dev>
References: <353392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353392/commits/57fb63c9314cf30e4c2b0abe5b0096fd73364007
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cynthion/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/cy/cynthion/package.nix

diff --git a/pkgs/by-name/cy/cynthion/package.nix b/pkgs/by-name/cy/cynthion/package.nix
new file mode 100644
index 000000000000..70c767cf8ef7
--- /dev/null
+++ b/pkgs/by-name/cy/cynthion/package.nix
@@ -0,0 +1,26 @@
+{
+  python3,
+  fetchFromGitHub,
+}:
+
+let
+  python = python3.override {
+    self = python3;
+    packageOverrides = _: super: {
+      amaranth = super.amaranth.overridePythonAttrs rec {
+        version = "0.4.1";
+
+        src = fetchFromGitHub {
+          owner = "amaranth-lang";
+          repo = "amaranth";
+          rev = "refs/tags/v${version}";
+          sha256 = "sha256-VMgycvxkphdpWIib7aZwh588En145RgYlG2Zfi6nnDo=";
+        };
+
+        postPatch = null;
+      };
+    };
+  };
+in
+
+python.pkgs.toPythonApplication python.pkgs.cynthion
