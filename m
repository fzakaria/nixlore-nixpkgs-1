From: "Johannes Maier" <johannes.maier@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcli: init at 2.0.0
Date: Fri, 24 Nov 2023 16:11:49 +0000
Message-ID: <269666.patch.40fb3ac069f0@nixpkgs.nixlore.dev>
In-Reply-To: <269666@nixpkgs.nixlore.dev>
References: <269666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269666/commits/40fb3ac069f0d865e411c3650a3cb52f45cf5676
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcli/package.nix | 33 ++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/gc/gcli/package.nix

diff --git a/pkgs/by-name/gc/gcli/package.nix b/pkgs/by-name/gc/gcli/package.nix
new file mode 100644
index 000000000000..081f96f0804e
--- /dev/null
+++ b/pkgs/by-name/gc/gcli/package.nix
@@ -0,0 +1,33 @@
+{ lib
+, fetchFromGitHub
+, stdenv
+, curl
+, autoreconfHook
+, pkg-config
+, byacc
+, flex
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gcli";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "herrhotzenplotz";
+    repo = "gcli";
+    rev = version;
+    hash = "sha256-ry+T39gFVPfHazAbv97UFpMIH1Dbbw6tZwsn9V4uRec=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkg-config byacc flex ];
+  buildInputs = [ curl ];
+
+  meta = with lib; {
+    description = "Portable Git(Hub|Lab|ea) CLI tool";
+    homepage = "https://herrhotzenplotz.de/gcli/";
+    changelog = "https://github.com/herrhotzenplotz/gcli/releases/tag/${version}";
+    license = licenses.bsd2;
+    mainProgram = "gcli";
+    maintainers = with maintainers; [ kenran ];
+  };
+}
