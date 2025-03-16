From: "nikolaiser" <mail@nikolaiser.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pulumiPackages.pulumi-language-scala: init at 0.3.2
Date: Sun, 16 Mar 2025 11:10:46 +0000
Message-ID: <390358.patch.a985d07b1908@nixpkgs.nixlore.dev>
In-Reply-To: <390358@nixpkgs.nixlore.dev>
References: <390358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390358/commits/a985d07b19088455a756a779fd30e97d44958bb5
X-GitHub-Login: nikolaiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pulumi/plugins/pulumi-scala/package.nix   | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-scala/package.nix

diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-scala/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-scala/package.nix
new file mode 100644
index 000000000000..37c0cdf79c8a
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-scala/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "pulumi-scala";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "VirtusLab";
+    repo = "besom";
+    tag = "v${version}";
+    hash = "sha256-ZOWC8S4OP2URfrzeegMmrJ9yC5xwCuC1cdEtBEsaCdk=";
+  };
+
+  sourceRoot = "source/language-plugin/pulumi-language-scala";
+  vendorHash = "sha256-GGkHKLKtcx/uW9CvrFIFKr2sZD3Mx0RYQM3lI9HvMXY=";
+
+  postInstall = ''
+    mv $out/bin/language-host $out/bin/${meta.mainProgram}
+  '';
+
+  meta = {
+    description = "Besom - a Pulumi SDK for Scala. Also, incidentally, a broom made of twigs tied round a stick. Brooms and besoms are used for protection, to ward off evil spirits, and cleansing of ritual spaces";
+    homepage = "https://github.com/VirtusLab/besom";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nikolaiser ];
+    mainProgram = "pulumi-language-scala";
+    platforms = lib.platforms.all;
+  };
+}
