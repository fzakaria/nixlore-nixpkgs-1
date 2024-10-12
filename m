From: "HadrienMP" <pro@hadrienmp.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shdotenv: init at 0.14.0
Date: Sat, 12 Oct 2024 22:24:44 +0000
Message-ID: <348161.patch.d2dedd3c316b@nixpkgs.nixlore.dev>
In-Reply-To: <348161@nixpkgs.nixlore.dev>
References: <348161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348161/commits/d2dedd3c316be6d8c5a529306ce1db19a2c1eae3
X-GitHub-Login: HadrienMP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: ジムワルド <96021122+zimward@users.noreply.github.com>
---
 pkgs/by-name/sh/shdotenv/package.nix | 37 ++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/sh/shdotenv/package.nix

diff --git a/pkgs/by-name/sh/shdotenv/package.nix b/pkgs/by-name/sh/shdotenv/package.nix
new file mode 100644
index 000000000000..13d19a867b5f
--- /dev/null
+++ b/pkgs/by-name/sh/shdotenv/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gawk,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "shdotenv";
+  version = "0.14.0";
+
+  src = fetchFromGitHub {
+    owner = "ko1nksm";
+    repo = "shdotenv";
+    rev = "v${version}";
+    hash = "sha256-3O9TUA3/vuC12OJTxVVoAGmgSRq+1xPG7LxX+aXqVCo=";
+  };
+
+  buildInputs = [
+    gawk
+  ];
+
+  preInstall = ''
+    export PREFIX="$out"
+    mkdir -p $out/bin
+  '';
+
+  meta = {
+    description = "Dotenv for shells with support for POSIX-compliant and multiple .env file syntax";
+    homepage = "https://github.com/ko1nksm/shdotenv";
+    license = lib.licenses.mit;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    maintainers = with lib.maintainers; [ hadrienmp ];
+    mainProgram = "shdotenv";
+    platforms = lib.platforms.all;
+  };
+}
