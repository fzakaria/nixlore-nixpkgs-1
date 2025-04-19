From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] just-formatter: init at 1.1.0
Date: Sat, 19 Apr 2025 09:13:48 +0000
Message-ID: <400011.patch.d5edf193f545@nixpkgs.nixlore.dev>
In-Reply-To: <400011@nixpkgs.nixlore.dev>
References: <400011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400011/commits/d5edf193f5450f070838f98ad3b9229812b64f3f
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/just-formatter/package.nix | 25 ++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/ju/just-formatter/package.nix

diff --git a/pkgs/by-name/ju/just-formatter/package.nix b/pkgs/by-name/ju/just-formatter/package.nix
new file mode 100644
index 000000000000..1fcbc2062e75
--- /dev/null
+++ b/pkgs/by-name/ju/just-formatter/package.nix
@@ -0,0 +1,25 @@
+{
+  fetchCrate,
+  lib,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "just-formatter";
+  version = "1.1.0";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-HTv55WquFieWmkEKX5sbBOVyYxzjcB/NrMkxbQsff90=";
+  };
+
+  cargoHash = "sha256-pJVvA2uzZzU5Rvh20gosYeasgCB6GAUjaWwqGWvLqAc=";
+
+  meta = {
+    homepage = "https://github.com/eli-yip/just-formatter";
+    description = "Format justfile from stdin to stdout";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ vuimuich ];
+    mainProgram = "just-formatter";
+  };
+}
