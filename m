From: "maskudo" <manujkarki101@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] feat: add iwe package
Date: Mon, 10 Feb 2025 10:40:44 +0000
Message-ID: <380863.patch.a36fbbd264fe@nixpkgs.nixlore.dev>
In-Reply-To: <380863@nixpkgs.nixlore.dev>
References: <380863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380863/commits/a36fbbd264fe68846a07fd11995654f114f3a17d
X-GitHub-Login: maskudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iw/iwe/package.nix | 48 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/iw/iwe/package.nix

diff --git a/pkgs/by-name/iw/iwe/package.nix b/pkgs/by-name/iw/iwe/package.nix
new file mode 100644
index 000000000000..3c7306a1a8be
--- /dev/null
+++ b/pkgs/by-name/iw/iwe/package.nix
@@ -0,0 +1,48 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, installShellFiles
+,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "iwe";
+  version = "0.0.17";
+
+  src = fetchFromGitHub {
+    owner = "iwe-org";
+    repo = "iwe";
+    tag = "iwe-v${version}";
+    hash = "sha256-eE84KzYJTJ39UDQt3VZpSIba/P+7VFR9K6+MSMlg0Wc=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-K8RxVYHh0pStQyHMiLLeUakAoK1IMoUtCNg70/NfDiI=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  buildPhase = ''
+    cargo build --release
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp -r target/release/iwe target/release/iwes $out/bin
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    installShellCompletion --cmd iwe --cmd iwes
+  '';
+
+  meta = with lib; {
+    description = "IWE - Markdown notes assistant";
+    homepage = "https://iwe.md/";
+    maintainers = [
+    ];
+    license = with licenses; [
+      asl20
+    ];
+    mainProgram = "iwe";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a58cf1edb0c..55d7e370803a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13979,6 +13979,8 @@ with pkgs;
 
   ir.lv2 = callPackage ../applications/audio/ir.lv2 { };
 
+  iwe = callPackage ../by-name/iw/iwe/package.nix {};
+
   jabcode = callPackage ../development/libraries/jabcode { };
 
   jabcode-writer = callPackage ../development/libraries/jabcode {
