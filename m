From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] mozcdic-ut-edict2: init at 0-unstable-2024-07-28
Date: Fri, 24 May 2024 10:20:23 +0000
Message-ID: <314248.patch.d148df37bbe4@nixpkgs.nixlore.dev>
In-Reply-To: <314248@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248/commits/d148df37bbe4348c4bfab2ceeb19f905fc4e1d99
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mozcdic-ut-edict2/package.nix | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/mo/mozcdic-ut-edict2/package.nix

diff --git a/pkgs/by-name/mo/mozcdic-ut-edict2/package.nix b/pkgs/by-name/mo/mozcdic-ut-edict2/package.nix
new file mode 100644
index 000000000000..37551d7e0d04
--- /dev/null
+++ b/pkgs/by-name/mo/mozcdic-ut-edict2/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "mozcdic-ut-edict2";
+  version = "0-unstable-2024-07-28";
+
+  src = fetchFromGitHub {
+    owner = "utuhiro78";
+    repo = "mozcdic-ut-edict2";
+    rev = "b2112277d0d479b9218f42772356da3601b3e8cf";
+    hash = "sha256-DIIp8FooWxyHMrQmq+2KUGEmYHKy+H6NtHrvRldxXqc=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dt $out mozcdic-ut-edict2.txt.tar.bz2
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
+    description = "Mozc UT EDICT2 Dictionary is a dictionary converted from EDICT2 for Mozc.";
+    homepage = "https://github.com/utuhiro78/mozcdic-ut-sudachidict";
+    license = with lib.licenses; [
+      asl20
+      cc-by-sa-40
+    ];
+    maintainers = with lib.maintainers; [ pineapplehunter ];
+    platforms = lib.platforms.all;
+    # this does not need to be separately built
+    # it only provides some zip files
+    hydraPlatforms = [ ];
+  };
+}
