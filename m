From: "Quantenzitrone" <nix@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protonhax: init at 1.0.5
Date: Thu, 23 May 2024 23:40:55 +0000
Message-ID: <314127.patch.012519a1ad9b@nixpkgs.nixlore.dev>
In-Reply-To: <314127@nixpkgs.nixlore.dev>
References: <314127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314127/commits/012519a1ad9b4995fdfe276896087da4a01afb45
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protonhax/package.nix | 33 +++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/pr/protonhax/package.nix

diff --git a/pkgs/by-name/pr/protonhax/package.nix b/pkgs/by-name/pr/protonhax/package.nix
new file mode 100644
index 000000000000..2bcbc453dddb
--- /dev/null
+++ b/pkgs/by-name/pr/protonhax/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "protonhax";
+  version = "1.0.5";
+
+  src = fetchFromGitHub {
+    owner = "jcnils";
+    repo = "protonhax";
+    rev = finalAttrs.version;
+    hash = "sha256-5G4MCWuaF/adSc9kpW/4oDWFFRpviTKMXYAuT2sFf9w=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm555 protonhax -t $out/bin
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Run programs inside your game proton's environment.";
+    homepage = "https://github.com/jcnils/protonhax";
+    license = lib.licenses.bsd3;
+    mainProgram = "protonhax";
+    maintainers = with lib.maintainers; [ quantenzitrone ];
+    platform = lib.platforms.linux;
+  };
+})
