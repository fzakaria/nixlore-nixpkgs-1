From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plasma-applet-commandoutput: init at 13
Date: Thu, 12 Sep 2024 17:32:18 +0000
Message-ID: <341426.patch.a843d10d76c7@nixpkgs.nixlore.dev>
In-Reply-To: <341426@nixpkgs.nixlore.dev>
References: <341426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341426/commits/a843d10d76c7dc9efe8a38095f7a9c9faf8ab1dd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plasma-applet-commandoutput/package.nix   | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/pl/plasma-applet-commandoutput/package.nix

diff --git a/pkgs/by-name/pl/plasma-applet-commandoutput/package.nix b/pkgs/by-name/pl/plasma-applet-commandoutput/package.nix
new file mode 100644
index 000000000000..f8589b98edb5
--- /dev/null
+++ b/pkgs/by-name/pl/plasma-applet-commandoutput/package.nix
@@ -0,0 +1,40 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "plasma-applet-commandoutput";
+  version = "13";
+
+  src = fetchFromGitHub {
+    owner = "Zren";
+    repo = "plasma-applet-commandoutput";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-Tjnm26EYKXtBM9JBHKI73AMvOW/rQ3qOw2JDYey7EfQ=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/plasma/plasmoids
+    cp -r package $out/share/plasma/plasmoids/com.github.zren.commandoutput
+
+    runHook postInstall
+  '';
+
+  meta = {
+    changelog = "https://github.com/Zren/plasma-applet-commandoutput/blob/${finalAttrs.src.rev}/Changelog.md";
+    description = "Run a command periodically and render its output";
+    homepage = "https://github.com/Zren/plasma-applet-commandoutput";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      matthiasbeyer
+      oliver-ni
+    ];
+  };
+})
