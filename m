From: "airRnot1106" <yngw.rintaro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iro: init at 0-unstable-2024-10-24
Date: Sun, 10 Nov 2024 08:58:57 +0000
Message-ID: <354947.patch.6995a813cdc3@nixpkgs.nixlore.dev>
In-Reply-To: <354947@nixpkgs.nixlore.dev>
References: <354947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354947/commits/6995a813cdc3839eef1e12c9ea5d98e063980585
X-GitHub-Login: airRnot1106
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/iro/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ir/iro/package.nix

diff --git a/pkgs/by-name/ir/iro/package.nix b/pkgs/by-name/ir/iro/package.nix
new file mode 100644
index 000000000000..6b55a4a56410
--- /dev/null
+++ b/pkgs/by-name/ir/iro/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "iro";
+  version = "0-unstable-2024-10-24";
+
+  src = fetchFromGitHub {
+    owner = "kyoheiu";
+    repo = "iro";
+    rev = "ba4adc00e13da9086389357b0e92e608928a8b39";
+    hash = "sha256-hGGrEGG1LyzfUCEnV7ahhRO0GrLk28xDWZEFqUHk1rE=";
+  };
+
+  cargoHash = "sha256-ZP0YO+5juxFGc2rtvNBvknlTJBrtr8HiuN6/kKW1WNU=";
+
+  meta = {
+    description = "CLI tool to convet Hex color code or RGB to color code, RGB, HSL and color name";
+    homepage = "https://github.com/kyoheiu/iro";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ airrnot ];
+    mainProgram = "iro";
+  };
+}
