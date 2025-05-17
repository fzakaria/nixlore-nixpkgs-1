From: "pingu" <nor@acorneroftheweb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tkey-verification: init at 1.0.0
Date: Sat, 17 May 2025 16:49:09 +0000
Message-ID: <408049.patch.6c978399dbb1@nixpkgs.nixlore.dev>
In-Reply-To: <408049@nixpkgs.nixlore.dev>
References: <408049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408049/commits/6c978399dbb10673067252afeeebd8d58667e98d
X-GitHub-Login: The1Penguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkey-verification/package.nix | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/tk/tkey-verification/package.nix

diff --git a/pkgs/by-name/tk/tkey-verification/package.nix b/pkgs/by-name/tk/tkey-verification/package.nix
new file mode 100644
index 000000000000..8ec15c7d6ade
--- /dev/null
+++ b/pkgs/by-name/tk/tkey-verification/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+buildGoModule rec {
+  pname = "tkey-verification";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "tillitis";
+    repo = "tkey-verification";
+    tag = "v${version}";
+    hash = "sha256-WoV0AsMWMupRW+rJpsD28zGdASzeqQmIu9OGvFNcSW4=";
+  };
+
+  vendorHash = "sha256-ikCn68wh+46KCEAHjlt7ATrIcPyIpL/WwR0b0rfdWfY=";
+
+  subPackages = [
+    "cmd/tkey-verification"
+  ];
+
+  meta = {
+    description = "Vendor signing and user verification of TKey genuineness";
+    homepage = "https://tillitis.se/app/tkey-device-verification/";
+    downloadPage = "https://github.com/tillitis/tkey-verification/releases";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ The1Penguin ];
+    platforms = lib.platforms.all;
+  };
+}
