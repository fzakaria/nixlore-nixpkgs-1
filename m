From: "Janik H." <janik@aq0.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] jitsi-prosody-plugins: init at 20240318
Date: Thu, 21 Mar 2024 19:48:13 +0000
Message-ID: <297809.patch.417ba422be25@nixpkgs.nixlore.dev>
In-Reply-To: <297809@nixpkgs.nixlore.dev>
References: <297809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297809/commits/417ba422be256f58bf70a2d19f63feb0c0bb8a53
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ji/jitsi-prosody-plugins/package.nix      | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ji/jitsi-prosody-plugins/package.nix

diff --git a/pkgs/by-name/ji/jitsi-prosody-plugins/package.nix b/pkgs/by-name/ji/jitsi-prosody-plugins/package.nix
new file mode 100644
index 000000000000..79e540ffd788
--- /dev/null
+++ b/pkgs/by-name/ji/jitsi-prosody-plugins/package.nix
@@ -0,0 +1,38 @@
+{ lib
+, fetchFromGitHub
+, stdenvNoCC
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "jitsi-prosody-plugins";
+  version = "20240318";
+
+  src = fetchFromGitHub {
+    owner = "jitsi-contrib";
+    repo = "prosody-plugins";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-ZApx7Z08dr1EFL5eelFG3IrfrAOpg5JqUX6hbodGwuo=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    rm LICENSE README.md */README*.md
+    rm -r images */docs
+    cp -r * $out/
+
+    runHook postInstall
+  '';
+
+  # nothing todo here
+  dontBuild = true;
+  dontConfigure = true;
+  dontFixup = true;
+
+  meta = with lib; {
+    description = "Prosody plugins for Jitsi";
+    homepage = "https://github.com/jitsi-contrib/prosody-plugins";
+    license = lib.licenses.apsl20;
+    maintainers = with lib.maintainers; [ janik ];
+  };
+})
