From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] amazon-ec2-utils: migrate to pkgs/by-name, format with nixfmt-rfc-style
Date: Tue, 17 Sep 2024 20:07:17 +0000
Message-ID: <342625.patch.7a386c3cc008@nixpkgs.nixlore.dev>
In-Reply-To: <342625@nixpkgs.nixlore.dev>
References: <342625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342625/commits/7a386c3cc008e142d2218c8885caa0cad2bd519d
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amazon-ec2-utils/package.nix  | 86 +++++++++++++++++++
 pkgs/tools/admin/amazon-ec2-utils/default.nix | 78 -----------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 86 insertions(+), 80 deletions(-)
 create mode 100644 pkgs/by-name/am/amazon-ec2-utils/package.nix
 delete mode 100644 pkgs/tools/admin/amazon-ec2-utils/default.nix

diff --git a/pkgs/by-name/am/amazon-ec2-utils/package.nix b/pkgs/by-name/am/amazon-ec2-utils/package.nix
new file mode 100644
index 000000000000..27fdef05c1a8
--- /dev/null
+++ b/pkgs/by-name/am/amazon-ec2-utils/package.nix
@@ -0,0 +1,86 @@
+{
+  stdenv,
+  lib,
+  bash,
+  curl,
+  fetchFromGitHub,
+  gawk,
+  installShellFiles,
+  python3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "amazon-ec2-utils";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "amazonlinux";
+    repo = "amazon-ec2-utils";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-plTBh2LAXkYVSxN0IZJQuPr7QxD7+OAqHl/Zl8JPCmg=";
+  };
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  buildInputs = [
+    bash
+    python3
+  ];
+
+  postInstall = ''
+    install -Dm755 -t $out/bin/ ebsnvme-id
+    install -Dm755 -t $out/bin/ ec2-metadata
+    install -Dm755 -t $out/bin/ ec2nvme-nsid
+    install -Dm755 -t $out/bin/ ec2udev-vbd
+
+    install -Dm644 -t $out/lib/udev/rules.d/ 51-ec2-hvm-devices.rules
+    install -Dm644 -t $out/lib/udev/rules.d/ 51-ec2-xen-vbd-devices.rules
+    install -Dm644 -t $out/lib/udev/rules.d/ 53-ec2-read-ahead-kb.rules
+    install -Dm644 -t $out/lib/udev/rules.d/ 70-ec2-nvme-devices.rules
+    install -Dm644 -t $out/lib/udev/rules.d/ 60-cdrom_id.rules
+
+    installManPage doc/*.8
+  '';
+
+  postFixup = ''
+    substituteInPlace $out/lib/udev/rules.d/{51-ec2-hvm-devices,70-ec2-nvme-devices}.rules \
+      --replace-fail '/usr/sbin' "$out/bin"
+
+    substituteInPlace $out/lib/udev/rules.d/53-ec2-read-ahead-kb.rules \
+      --replace-fail '/bin/awk' '${gawk}/bin/awk'
+
+    substituteInPlace "$out/bin/ec2-metadata" \
+      --replace-fail 'curl' '${curl}/bin/curl'
+  '';
+
+  doInstallCheck = true;
+
+  # We cannot run
+  #     ec2-metadata --help
+  # because it actually checks EC2 metadata even if --help is given
+  # so it won't work in the test sandbox.
+  installCheckPhase = ''
+    $out/bin/ebsnvme-id --help
+  '';
+
+  meta = with lib; {
+    changelog = "https://github.com/amazonlinux/amazon-ec2-utils/releases/tag/v${version}";
+    description = "Contains a set of utilities and settings for Linux deployments in EC2";
+    homepage = "https://github.com/amazonlinux/amazon-ec2-utils";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      ketzacoatl
+      thefloweringash
+      anthonyroussel
+    ];
+  };
+}
diff --git a/pkgs/tools/admin/amazon-ec2-utils/default.nix b/pkgs/tools/admin/amazon-ec2-utils/default.nix
deleted file mode 100644
index 5458572f311c..000000000000
--- a/pkgs/tools/admin/amazon-ec2-utils/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, bash
-, python3
-, installShellFiles
-, gawk
-, curl
-}:
-
-stdenv.mkDerivation rec {
-  pname = "amazon-ec2-utils";
-  version = "2.2.0";
-
-  src = fetchFromGitHub {
-    owner = "amazonlinux";
-    repo = "amazon-ec2-utils";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-plTBh2LAXkYVSxN0IZJQuPr7QxD7+OAqHl/Zl8JPCmg=";
-  };
-
-  outputs = [ "out" "man" ];
-
-  strictDeps = true;
-
-  buildInputs = [
-    bash
-    python3
-  ];
-
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  installPhase = ''
-    install -Dm755 -t $out/bin/ ebsnvme-id
-    install -Dm755 -t $out/bin/ ec2-metadata
-    install -Dm755 -t $out/bin/ ec2nvme-nsid
-    install -Dm755 -t $out/bin/ ec2udev-vbd
-
-    install -Dm644 -t $out/lib/udev/rules.d/ 51-ec2-hvm-devices.rules
-    install -Dm644 -t $out/lib/udev/rules.d/ 51-ec2-xen-vbd-devices.rules
-    install -Dm644 -t $out/lib/udev/rules.d/ 53-ec2-read-ahead-kb.rules
-    install -Dm644 -t $out/lib/udev/rules.d/ 70-ec2-nvme-devices.rules
-    install -Dm644 -t $out/lib/udev/rules.d/ 60-cdrom_id.rules
-
-    installManPage doc/*.8
-  '';
-
-  postFixup = ''
-    for i in $out/etc/udev/rules.d/*.rules $out/lib/udev/rules.d/*.rules ; do
-      substituteInPlace "$i" \
-        --replace '/usr/sbin' "$out/bin" \
-        --replace '/bin/awk' '${gawk}/bin/awk'
-    done
-
-    substituteInPlace "$out/bin/ec2-metadata" \
-      --replace 'curl' '${curl}/bin/curl'
-  '';
-
-  doInstallCheck = true;
-
-  # We cannot run
-  #     ec2-metadata --help
-  # because it actually checks EC2 metadata even if --help is given
-  # so it won't work in the test sandbox.
-  installCheckPhase = ''
-    $out/bin/ebsnvme-id --help
-  '';
-
-  meta = with lib; {
-    changelog = "https://github.com/amazonlinux/amazon-ec2-utils/releases/tag/v${version}";
-    description = "Contains a set of utilities and settings for Linux deployments in EC2";
-    homepage = "https://github.com/amazonlinux/amazon-ec2-utils";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ketzacoatl thefloweringash anthonyroussel ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0515125e06fc..96f0ba831f9a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2980,8 +2980,6 @@ with pkgs;
 
   alpine-make-vm-image = callPackage ../tools/virtualization/alpine-make-vm-image { };
 
-  amazon-ec2-utils = callPackage ../tools/admin/amazon-ec2-utils { };
-
   amazon-ecs-cli = callPackage ../tools/virtualization/amazon-ecs-cli { };
 
   amazon-qldb-shell = callPackage ../development/tools/amazon-qldb-shell {
