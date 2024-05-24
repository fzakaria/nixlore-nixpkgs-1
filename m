From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] jp-zip-codes: init at 0-unstable-2024-08-01
Date: Fri, 24 May 2024 10:20:20 +0000
Message-ID: <314248.patch.633055a2bd74@nixpkgs.nixlore.dev>
In-Reply-To: <314248@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248/commits/633055a2bd74b4ed53e6130e32dead37db7ff7bf
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jp-zip-codes/package.nix | 44 ++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/jp/jp-zip-codes/package.nix

diff --git a/pkgs/by-name/jp/jp-zip-codes/package.nix b/pkgs/by-name/jp/jp-zip-codes/package.nix
new file mode 100644
index 000000000000..617841bc8837
--- /dev/null
+++ b/pkgs/by-name/jp/jp-zip-codes/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "jp-zip-code";
+  version = "0-unstable-2024-08-01";
+
+  src = fetchFromGitHub {
+    owner = "musjj";
+    repo = "jp-zip-codes";
+    rev = "94139331b79d8e23cd089fb9ad511ce55079154a";
+    hash = "sha256-e+wsJv2cP2wUwVNimWy0eYr32pr7YUy8pJAYDYbk0zo=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    install -Dt $out ken_all.zip
+    install -Dt $out jigyosyo.zip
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
+    description = "Zip files containing japanese zip codes";
+    longDescription = "Zip files with japanese zip codes for japanese IME dictionaries";
+    homepage = "https://github.com/musjj/jp-zip-codes";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ pineapplehunter ];
+    platforms = lib.platforms.all;
+    # this does not need to be separately built
+    # it only provides some zip files
+    hydraPlatforms = [ ];
+  };
+}
