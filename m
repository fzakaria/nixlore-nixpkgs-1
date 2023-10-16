From: "Tochiaha" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seclists: init at 2023.3
Date: Mon, 16 Oct 2023 05:04:59 +0000
Message-ID: <261326.patch.3ebfb7e94e5d@nixpkgs.nixlore.dev>
In-Reply-To: <261326@nixpkgs.nixlore.dev>
References: <261326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261326/commits/3ebfb7e94e5d1c4304f699ec4da23313c75e7377
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/seclists/default.nix | 31 ++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/tools/security/seclists/default.nix

diff --git a/pkgs/tools/security/seclists/default.nix b/pkgs/tools/security/seclists/default.nix
new file mode 100644
index 000000000000..11a9767b31a8
--- /dev/null
+++ b/pkgs/tools/security/seclists/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+}:
+
+stdenv.mkDerivation rec {
+  pname = "seclists";
+  version = "2023.3";
+
+  src = fetchFromGitLab {
+    group = "kalilinux";
+    owner = "packages";
+    repo = "seclists";
+    rev = "upstream/${version}";
+    hash = "sha256-mJgCzp8iKzSWf4Tud5xDpnuY4aNJmnEo/hTcuGTaOWM=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -r * $out/bin
+  '';
+
+  meta = with lib; {
+    description = "Seclists packaging for Kali Linux";
+    homepage = "https://gitlab.com/kalilinux/packages/seclists/-/archive/upstream/2023.3/seclists-upstream-2023.3.tar.gz";
+    license = licenses.mit;
+    maintainers = with maintainers; [ Tochiaha ];
+    mainProgram = "seclists";
+    platforms = platforms.all;
+  };
+}
