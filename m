From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] mozcdic-ut-skk-jisyo: init at 0-unstable-2024-07-27
Date: Fri, 24 May 2024 10:20:28 +0000
Message-ID: <314248.patch.58a342c6375e@nixpkgs.nixlore.dev>
In-Reply-To: <314248@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248/commits/58a342c6375eae7531d05b87b53aff9ccf83ef9b
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mo/mozcdic-ut-skk-jisyo/package.nix       | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/mo/mozcdic-ut-skk-jisyo/package.nix

diff --git a/pkgs/by-name/mo/mozcdic-ut-skk-jisyo/package.nix b/pkgs/by-name/mo/mozcdic-ut-skk-jisyo/package.nix
new file mode 100644
index 000000000000..a88036c4cec6
--- /dev/null
+++ b/pkgs/by-name/mo/mozcdic-ut-skk-jisyo/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "mozcdic-ut-skk-jisyo";
+  version = "0-unstable-2024-07-27";
+
+  src = fetchFromGitHub {
+    owner = "utuhiro78";
+    repo = "mozcdic-ut-skk-jisyo";
+    rev = "7300f19e6a3f27334ed7af64589de8782549a13f";
+    hash = "sha256-LJ1rP+uyh8K3IWCgKMDYt0EwEDiQqQL+wBdQCFbZM/k=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dt $out mozcdic-ut-skk-jisyo.txt.tar.bz2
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
+    description = "Mozc UT SKK-JISYO Dictionary is a dictionary converted from SKK-JISYO for Mozc.";
+    homepage = "https://github.com/utuhiro78/mozcdic-ut-sudachidict";
+    license = with lib.licenses; [
+      asl20
+      gpl2
+    ];
+    maintainers = with lib.maintainers; [ pineapplehunter ];
+    platforms = lib.platforms.all;
+    # this does not need to be separately built
+    # it only provides some zip files
+    hydraPlatforms = [ ];
+  };
+}
