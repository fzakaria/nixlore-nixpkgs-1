From: "MikeHorn-git" <MikeHornProton@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bmctools: init at 3.0.4
Date: Fri, 30 May 2025 16:13:33 +0000
Message-ID: <412398.patch.b286e30571fc@nixpkgs.nixlore.dev>
In-Reply-To: <412398@nixpkgs.nixlore.dev>
References: <412398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412398/commits/b286e30571fc885c40da5741c8e36a0ec538a298
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bm/bmctools/package.nix | 33 ++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/bm/bmctools/package.nix

diff --git a/pkgs/by-name/bm/bmctools/package.nix b/pkgs/by-name/bm/bmctools/package.nix
new file mode 100644
index 000000000000..c499a056381f
--- /dev/null
+++ b/pkgs/by-name/bm/bmctools/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication {
+  pname = "bmc-tools";
+  version = "3.0.4";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "ANSSI-FR";
+    repo = "bmc-tools";
+    rev = "94037ce01ceb651a10b04e3275b53face69f9e03";
+    hash = "sha256-4sW/vSPsx+MIpUV1/V7kseTkGJqiDlCo3G1omOxKHJk=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp $src/bmc-tools.py $out/bin/bmc-tools
+    chmod +x $out/bin/bmc-tools
+  '';
+
+  meta = {
+    description = "RDP Bitmap Cache parser";
+    homepage = "https://github.com/ANSSI-FR/bmc-tools";
+    license = lib.licenses.cecill21;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ mikehorn ];
+    mainProgram = "bmc-tools";
+  };
+}
