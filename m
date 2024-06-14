From: "Spy" <spy@cosmics.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] start-stop-daemon: initial commit at version 1.22.1
Date: Fri, 14 Jun 2024 07:15:59 +0000
Message-ID: <319741.patch.30b93fc32a46@nixpkgs.nixlore.dev>
In-Reply-To: <319741@nixpkgs.nixlore.dev>
References: <319741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319741/commits/30b93fc32a466571cd8a295e778621e3e3c85661
X-GitHub-Login: supercoolspy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/start-stop-daemon/package.nix | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/st/start-stop-daemon/package.nix

diff --git a/pkgs/by-name/st/start-stop-daemon/package.nix b/pkgs/by-name/st/start-stop-daemon/package.nix
new file mode 100644
index 000000000000..287727acf363
--- /dev/null
+++ b/pkgs/by-name/st/start-stop-daemon/package.nix
@@ -0,0 +1,31 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, gnumake
+}:
+
+stdenv.mkDerivation rec {
+  pname = "start-stop-daemon";
+  version = "1.22.1";
+
+  src = fetchFromGitHub {
+    owner = "zeppe-lin";
+    repo = "start-stop-daemon";
+    rev = "v${version}";
+    hash = "sha256-zeem291FACUxX5eodwXi/Z3xG0NHQDNWCIKiD25NfKc=";
+  };
+
+  preConfigure = ''
+    substituteInPlace config.mk \
+      --replace "/usr/local" "$out"
+  '';
+
+  meta = with lib; {
+    description = "Start and stop daemon programs";
+    homepage = "https://github.com/zeppe-lin/start-stop-daemon";
+    license = licenses.gpl2;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ supercoolspy ];
+    mainProgram = "start-stop-daemon";
+  };
+}
