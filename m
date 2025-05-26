From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] teleport_18: init at 18.1.1
Date: Mon, 26 May 2025 12:06:49 +0000
Message-ID: <411095.patch.f073e6214c3f@nixpkgs.nixlore.dev>
In-Reply-To: <411095@nixpkgs.nixlore.dev>
References: <411095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411095/commits/f073e6214c3f901184a625869c8761b6ae6f892f
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/teleport.nix                |  1 +
 pkgs/by-name/te/teleport_18/package.nix | 16 ++++++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/te/teleport_18/package.nix

diff --git a/nixos/tests/teleport.nix b/nixos/tests/teleport.nix
index e9b3193448d3..6b8acb332c43 100644
--- a/nixos/tests/teleport.nix
+++ b/nixos/tests/teleport.nix
@@ -11,6 +11,7 @@ let
   packages = with pkgs; {
     "16" = teleport_16;
     "17" = teleport_17;
+    "18" = teleport_18;
   };
 
   minimal = package: {
diff --git a/pkgs/by-name/te/teleport_18/package.nix b/pkgs/by-name/te/teleport_18/package.nix
new file mode 100644
index 000000000000..72a558a5e20b
--- /dev/null
+++ b/pkgs/by-name/te/teleport_18/package.nix
@@ -0,0 +1,16 @@
+{
+  buildTeleport,
+  buildGo124Module,
+  wasm-bindgen-cli_0_2_99,
+}:
+
+buildTeleport rec {
+  version = "18.1.1";
+  hash = "sha256-xhf6WwgR3VwjtvFo0/b9A0RcyY7dklPfPUakludUmm8=";
+  vendorHash = "sha256-63pqTI92045/V8Gf+TDKUWLV9eO4hVKOHtgWbYnAf6I=";
+  pnpmHash = "sha256-ZuMMacsyr2rGLVDlaEwA7IbZZfGBuTRBOv4Q6XIjDek=";
+  cargoHash = "sha256-ia4We4IfIkqz82aFMVvXdzjDXw0w+OJSPVdutfau6PA=";
+
+  wasm-bindgen-cli = wasm-bindgen-cli_0_2_99;
+  buildGoModule = buildGo124Module;
+}
