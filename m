From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flirt: init at 0.2
Date: Thu, 05 Dec 2024 20:07:43 +0000
Message-ID: <362189.patch.9751944f85ec@nixpkgs.nixlore.dev>
In-Reply-To: <362189@nixpkgs.nixlore.dev>
References: <362189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362189/commits/9751944f85ec82d456d8a231ca0512e05d32b31a
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flirt/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/fl/flirt/package.nix

diff --git a/pkgs/by-name/fl/flirt/package.nix b/pkgs/by-name/fl/flirt/package.nix
new file mode 100644
index 000000000000..a01722b656a6
--- /dev/null
+++ b/pkgs/by-name/fl/flirt/package.nix
@@ -0,0 +1,29 @@
+{
+  rustPlatform,
+  fetchFromSourcehut,
+  lib,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "flirt";
+  version = "0.2";
+
+  src = fetchFromSourcehut {
+    owner = "~hadronized";
+    repo = "flirt";
+    rev = "v${version}";
+    hash = "sha256-NV6UP7fPTcn0WrZwIfe1zuZW6hJDuxrfATM2Gpx0yr0=";
+  };
+
+  cargoHash = "sha256-gVtRU+tjwf3rTei/TjUFYSMvLB9g6gNeGYO+9NBxgYQ=";
+
+  meta = {
+    description = "FiLe InteRacT, the file interaction tool for your command line";
+    homepage = "https://git.sr.ht/~hadronized/flirt";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      adda
+    ];
+    mainProgram = "flirt";
+  };
+}
