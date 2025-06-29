From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asahi-fwextract: init at 0.7.9
Date: Sun, 29 Jun 2025 01:09:01 +0000
Message-ID: <420893.patch.51e4a6c7c387@nixpkgs.nixlore.dev>
In-Reply-To: <420893@nixpkgs.nixlore.dev>
References: <420893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420893/commits/51e4a6c7c38779e8aa613c9ef564f535177e6148
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asahi-fwextract/package.nix | 45 +++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/as/asahi-fwextract/package.nix

diff --git a/pkgs/by-name/as/asahi-fwextract/package.nix b/pkgs/by-name/as/asahi-fwextract/package.nix
new file mode 100644
index 000000000000..0db932bcaf0c
--- /dev/null
+++ b/pkgs/by-name/as/asahi-fwextract/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  gzip,
+  gnutar,
+  lzfse,
+  nix-update-script,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "asahi-fwextract";
+  version = "0.7.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AsahiLinux";
+    repo = "asahi-installer";
+    tag = "v${version}";
+    hash = "sha256-vbhepoZ52k5tW2Gd7tfQTZ5CLqzhV7dUcVh6+AYwECk=";
+  };
+
+  postPatch = ''
+    substituteInPlace asahi_firmware/img4.py \
+      --replace-fail 'liblzfse.so' '${lzfse}/lib/liblzfse.so'
+    substituteInPlace asahi_firmware/update.py \
+      --replace-fail '"tar"' '"${gnutar}/bin/tar"' \
+      --replace-fail '"xf"' '"-x", "-I", "${gzip}/bin/gzip", "-f"'
+  '';
+
+  build-system = [ python3.pkgs.setuptools ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Asahi firmware extraction script";
+    homepage = "https://github.com/AsahiLinux/asahi-installer";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ normalcea ];
+    mainProgram = "asahi-fwextract";
+    platforms = [ "aarch64-linux" ];
+  };
+}
