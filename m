From: "gaykitty" <126119280+gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsgain: init at 3.4
Date: Sun, 24 Dec 2023 15:32:38 +0000
Message-ID: <276492.patch.6f5d1f876a63@nixpkgs.nixlore.dev>
In-Reply-To: <276492@nixpkgs.nixlore.dev>
References: <276492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276492/commits/6f5d1f876a6346395306d3aab4800a5a167efc4b
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/rsgain/default.nix | 34 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/tools/audio/rsgain/default.nix

diff --git a/pkgs/tools/audio/rsgain/default.nix b/pkgs/tools/audio/rsgain/default.nix
new file mode 100644
index 000000000000..cad4c52f3200
--- /dev/null
+++ b/pkgs/tools/audio/rsgain/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, libebur128
+, taglib
+, ffmpeg
+, inih
+, fmt
+, libz
+}:
+
+stdenv.mkDerivation rec {
+  pname = "rsgain";
+  version = "3.4";
+
+  src = fetchFromGitHub {
+    owner = "complexlogic";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-AiNjsrwTF6emcwXo2TPMbs8mLavGS7NsvytAppMGKfY=";
+  };
+
+  buildInputs = [ libebur128 taglib ffmpeg inih fmt libz ];
+  nativeBuildInputs = [ cmake pkg-config ];
+
+  meta = with lib; {
+    description = "A simple, but powerful ReplayGain 2.0 tagging utility ";
+    changelog = "https://github.com/complexlogic/rsgain/releases/tag/v${version}";
+    maintainers = [ maintainers.gaykitty ];
+    license = licenses.bsd2;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60b5802a02a5..df3925295736 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26952,6 +26952,8 @@ with pkgs;
 
   rpcsvc-proto = callPackage ../tools/misc/rpcsvc-proto { };
 
+  rsgain = callPackage ../tools/audio/rsgain { };
+
   libmysqlclient = libmysqlclient_3_3;
   libmysqlclient_3_1 = mariadb-connector-c_3_1;
   libmysqlclient_3_2 = mariadb-connector-c_3_2;
