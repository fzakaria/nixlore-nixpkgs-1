From: "MikeHorn-git" <MikeHornProton@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bmc-tools: init at 3.0.4
Date: Fri, 30 May 2025 17:06:43 +0000
Message-ID: <412421.patch.b96cbfe0e8f8@nixpkgs.nixlore.dev>
In-Reply-To: <412421@nixpkgs.nixlore.dev>
References: <412421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412421/commits/b96cbfe0e8f8b23ba156aeb801c9370382444c66
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bm/bmc-tools/package.nix | 35 +++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/bm/bmc-tools/package.nix

diff --git a/pkgs/by-name/bm/bmc-tools/package.nix b/pkgs/by-name/bm/bmc-tools/package.nix
new file mode 100644
index 000000000000..063d5a589c81
--- /dev/null
+++ b/pkgs/by-name/bm/bmc-tools/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication {
+  pname = "bmc-tools";
+  version = "3.0.4-unstable-2025-01-21";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "ANSSI-FR";
+    repo = "bmc-tools";
+    rev = "94037ce01ceb651a10b04e3275b53face69f9e03";
+    hash = "sha256-4sW/vSPsx+MIpUV1/V7kseTkGJqiDlCo3G1omOxKHJk=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 bmc-tools.py $out/bin/bmc-tools
+
+    runHook postInstall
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
