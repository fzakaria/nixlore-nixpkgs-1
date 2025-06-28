From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alsa-ucm-conf-asahi: init at 8
Date: Sat, 28 Jun 2025 18:03:27 +0000
Message-ID: <420806.patch.2ec2fd7aaa07@nixpkgs.nixlore.dev>
In-Reply-To: <420806@nixpkgs.nixlore.dev>
References: <420806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420806/commits/2ec2fd7aaa07f64efe2f4980ebfdbf2a6a194824
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../al/alsa-ucm-conf-asahi/package.nix        | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix

diff --git a/pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix b/pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix
new file mode 100644
index 000000000000..416ce1b568f9
--- /dev/null
+++ b/pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+  symlinkJoin,
+  alsa-ucm-conf,
+}:
+let
+  alsa-ucm-conf-asahi = stdenvNoCC.mkDerivation (finalAttrs: {
+    pname = "alsa-ucm-conf-asahi";
+    version = "8";
+
+    src = fetchFromGitHub {
+      owner = "AsahiLinux";
+      repo = "alsa-ucm-conf-asahi";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-FPrAzscc1ICSCQSqULaGLqG4UCq8GZU9XLV7TUSBBRM=";
+    };
+
+    installPhase = ''
+      runHook preInstall
+
+      find ucm2/conf.d -type f -exec install -Dm644 "{}" "$out/share/alsa/{}" \;
+
+      runHook postInstall
+    '';
+
+    passthru = {
+      updateScript = nix-update-script { };
+    };
+
+    meta = {
+      description = "ALSA Use Case Manager configuration (and topologies) for Apple silicon devices";
+      homepage = "https://github.com/AsahiLinux/alsa-ucm-conf-asahi";
+      changelog = "https://github.com/AsahiLinux/alsa-ucm-conf-asahi/releases/tag/${finalAttrs.src.tag}";
+      license = lib.licenses.bsd3;
+      maintainers = with lib.maintainers; [ normalcea ];
+      platforms = [ "aarch64-linux" ];
+    };
+  });
+in
+symlinkJoin {
+  inherit (alsa-ucm-conf-asahi)
+    pname
+    version
+    src
+    passthru
+    meta
+    ;
+  paths = [
+    alsa-ucm-conf
+    alsa-ucm-conf-asahi
+  ];
+}
