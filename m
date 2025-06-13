From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] plasticscm-client-complete: init at 11.0.16.9791
Date: Fri, 13 Jun 2025 12:50:41 +0000
Message-ID: <416436.patch.aec2599d8658@nixpkgs.nixlore.dev>
In-Reply-To: <416436@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436/commits/aec2599d8658bea02c091a954cc8264d322481f6
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pl/plasticscm-client-complete/package.nix | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/pl/plasticscm-client-complete/package.nix

diff --git a/pkgs/by-name/pl/plasticscm-client-complete/package.nix b/pkgs/by-name/pl/plasticscm-client-complete/package.nix
new file mode 100644
index 000000000000..af9a4b6d281d
--- /dev/null
+++ b/pkgs/by-name/pl/plasticscm-client-complete/package.nix
@@ -0,0 +1,26 @@
+{
+  buildEnv,
+  lib,
+  plasticscm-client-core,
+  plasticscm-client-gui,
+}:
+buildEnv {
+  pname = "plasticscm-client-complete";
+  inherit (plasticscm-client-core) version;
+  name = "plasticscm-client-complete-${plasticscm-client-core.version}";
+
+  paths = [
+    plasticscm-client-core
+    plasticscm-client-gui
+  ];
+
+  meta = {
+    homepage = "https://www.plasticscm.com";
+    description = "SCM by Unity for game development";
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "plasticgui";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ musjj ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
