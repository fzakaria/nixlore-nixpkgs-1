From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] jawiki-all-titles-in-ns0: init at 0-unstable-2024-09-11
Date: Fri, 24 May 2024 10:20:21 +0000
Message-ID: <314248.patch.392ec6ad7aa1@nixpkgs.nixlore.dev>
In-Reply-To: <314248@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248/commits/392ec6ad7aa1d0036e0996785d5922a0924a6f96
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ja/jawiki-all-titles-in-ns0/package.nix   | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ja/jawiki-all-titles-in-ns0/package.nix

diff --git a/pkgs/by-name/ja/jawiki-all-titles-in-ns0/package.nix b/pkgs/by-name/ja/jawiki-all-titles-in-ns0/package.nix
new file mode 100644
index 000000000000..3c79b955f99c
--- /dev/null
+++ b/pkgs/by-name/ja/jawiki-all-titles-in-ns0/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "jawiki-all-titles-in-ns0";
+  version = "0-unstable-2024-09-11";
+
+  src = fetchFromGitHub {
+    owner = "musjj";
+    repo = "jawiki-archive";
+    rev = "d205f63665e351ea853edc72157f14daa22a227f";
+    hash = "sha256-Jj2vH8UMhgSzWv+RnOipnVNSdeOF6jttcLN/kVYa4D4=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp jawiki-latest-all-titles-in-ns0.gz $out/jawiki-all-titles-in-ns0.gz
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version"
+      "branch"
+    ];
+  };
+
+  meta = {
+    description = "A jawiki dump list of page titles in main namespace";
+    homepage = "https://dumps.wikimedia.org/backup-index.html";
+    license = with lib.licenses; [
+      fdl13Only
+      cc-by-sa-30
+    ];
+    maintainers = with lib.maintainers; [ pineapplehunter ];
+    platforms = lib.platforms.all;
+    # this does not need to be separately built
+    # it only provides a dump gz file
+    hydraPlatforms = [ ];
+  };
+}
