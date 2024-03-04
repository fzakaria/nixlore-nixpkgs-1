From: "Leandro Emmanuel Reina Kiperman" <leandro@kip93.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ansilove: init at 4.2.0
Date: Mon, 04 Mar 2024 01:35:19 +0000
Message-ID: <293143.patch.1d8362ecd5db@nixpkgs.nixlore.dev>
In-Reply-To: <293143@nixpkgs.nixlore.dev>
References: <293143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293143/commits/1d8362ecd5db262ae8257e862c98f820be5505c2
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansilove/package.nix | 30 ++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/an/ansilove/package.nix

diff --git a/pkgs/by-name/an/ansilove/package.nix b/pkgs/by-name/an/ansilove/package.nix
new file mode 100644
index 000000000000..110509c4cbc2
--- /dev/null
+++ b/pkgs/by-name/an/ansilove/package.nix
@@ -0,0 +1,30 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, libansilove
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ansilove";
+  version = "4.2.0";
+
+  src = fetchFromGitHub {
+    owner = "ansilove";
+    repo = "ansilove";
+    rev = version;
+    hash = "sha256-cIJBerIbVY/V2LVupBLapmeHDWlBd49M5IjKPFM5OcE=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ libansilove ];
+
+  meta = with lib; {
+    mainProgram = "ansilove";
+    description = "ANSI and ASCII art to PNG converter in C";
+    homepage = "https://www.ansilove.org/";
+    license = licenses.bsd2;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ kip93 ];
+  };
+}
