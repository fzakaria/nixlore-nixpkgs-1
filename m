From: "Harbiinger" <Harbiinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] weektodo: init at 2.2.0
Date: Wed, 08 Jan 2025 13:40:02 +0000
Message-ID: <372139.patch.52ae31f5050f@nixpkgs.nixlore.dev>
In-Reply-To: <372139@nixpkgs.nixlore.dev>
References: <372139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372139/commits/52ae31f5050faf07592845033dba487fc9a10c51
X-GitHub-Login: Harbiinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weektodo/package.nix | 41 ++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/we/weektodo/package.nix

diff --git a/pkgs/by-name/we/weektodo/package.nix b/pkgs/by-name/we/weektodo/package.nix
new file mode 100644
index 000000000000..98b6588d5f38
--- /dev/null
+++ b/pkgs/by-name/we/weektodo/package.nix
@@ -0,0 +1,41 @@
+{
+  appimageTools,
+  fetchurl,
+  lib,
+}:
+let
+  pname = "weektodo";
+  version = "2.2.0";
+
+  src = fetchurl {
+    url = "https://github.com/manuelernestog/weektodo/releases/download/v2.2.0/WeekToDo-2.2.0.AppImage";
+    hash = "sha256-5MmvmtsLFrifzPQk1zgLwKQz30XiYTU0lBe7gaAZyMA=";
+  };
+
+  appimageContents = appimageTools.extract { inherit pname version src; };
+
+in
+
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    desktop_file="${appimageContents}/weektodo.desktop"
+    install -m 444 -D "$desktop_file" $out/share/applications/weektodo.desktop
+    sed -i 's/.*Exec.*/Exec=weektodo/' $out/share/applications/weektodo.desktop
+    install -m 444 -D ${appimageContents}/weektodo.png $out/share/icons/hicolor/256x256/apps/weektodo.png
+  '';
+
+  meta = {
+    description = "WeekToDo";
+    longDescription = ''
+       WeekToDo is a Free and Open Source Minimalist Weekly Planner and To Do list App focused on privacy. Available for Windows, Mac, Linux or online.
+    '';
+    homepage = "https://weektodo.me/";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "weektodo";
+    maintainers = with lib.maintainers; [ harbiinger ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
