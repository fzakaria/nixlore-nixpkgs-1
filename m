From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinzel: init at 0-unstable-2020-07-22
Date: Fri, 14 Jun 2024 13:00:11 +0000
Message-ID: <319822.patch.200bd2995e04@nixpkgs.nixlore.dev>
In-Reply-To: <319822@nixpkgs.nixlore.dev>
References: <319822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319822/commits/200bd2995e04d24935fcd74bdbcc308e6ad3baf0
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cinzel/package.nix | 39 ++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ci/cinzel/package.nix

diff --git a/pkgs/by-name/ci/cinzel/package.nix b/pkgs/by-name/ci/cinzel/package.nix
new file mode 100644
index 000000000000..21e22474a342
--- /dev/null
+++ b/pkgs/by-name/ci/cinzel/package.nix
@@ -0,0 +1,39 @@
+{ lib, stdenvNoCC, fetchFromGitHub, rename, nix-update-script }:
+
+stdenvNoCC.mkDerivation {
+  pname = "cinzel";
+  version = "0-unstable-2020-07-22";
+
+  src = fetchFromGitHub {
+    owner = "NDISCOVER";
+    repo = "Cinzel";
+    rev = "dd598495b0fb2ad84270d5cc75d642d2f1e8eabf";
+    hash = "sha256-V3vSxe5eHN0BUplzmmBchzuV+gz36WfgZZezJ6NfaWg=";
+  };
+
+  outputs = [ "out" "variable" ];
+
+  nativeBuildInputs = [ rename ];
+
+  installPhase = ''
+    runHook preInstall
+
+    rename 's/\[wght\]//g' "" fonts/variable/*
+    install -Dm644 fonts/ttf/*.ttf -t $out/share/fonts/truetype
+    install -Dm644 fonts/variable/*.ttf -t $variable/share/fonts/truetype
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    homepage = "https://github.com/NDISCOVER/Cinzel";
+    description = "Typeface inspired in First Century Roman Inscriptions";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.marijanp ];
+  };
+}
