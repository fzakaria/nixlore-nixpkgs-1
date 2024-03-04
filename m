From: "Leandro Emmanuel Reina Kiperman" <leandro@kip93.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libansilove: init at 1.4.1
Date: Mon, 04 Mar 2024 01:35:18 +0000
Message-ID: <293143.patch.e589ae9304d4@nixpkgs.nixlore.dev>
In-Reply-To: <293143@nixpkgs.nixlore.dev>
References: <293143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293143/commits/e589ae9304d4a212866368062b21ba42b17d1f1f
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libansilove/package.nix | 29 +++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/li/libansilove/package.nix

diff --git a/pkgs/by-name/li/libansilove/package.nix b/pkgs/by-name/li/libansilove/package.nix
new file mode 100644
index 000000000000..b543e9b3f403
--- /dev/null
+++ b/pkgs/by-name/li/libansilove/package.nix
@@ -0,0 +1,29 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, gd
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libansilove";
+  version = "1.4.1";
+
+  src = fetchFromGitHub {
+    owner = "ansilove";
+    repo = "libansilove";
+    rev = version;
+    hash = "sha256-5ieahoxxT+7O47ZNP0hRzUOSCg9ayTqDq0soMhmVNpk=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ gd ];
+
+  meta = with lib; {
+    description = "Library for converting ANSI, ASCII, and other formats to PNG";
+    homepage = "https://www.ansilove.org/";
+    license = licenses.bsd2;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ kip93 ];
+  };
+}
