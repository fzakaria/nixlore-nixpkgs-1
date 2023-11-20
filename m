From: "Arthur" <arth.sh@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] newsraft: init at 0.21
Date: Mon, 20 Nov 2023 20:14:04 +0000
Message-ID: <268804.patch.71d7c6078389@nixpkgs.nixlore.dev>
In-Reply-To: <268804@nixpkgs.nixlore.dev>
References: <268804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268804/commits/71d7c6078389d02442881b0314ce97a16a27a47b
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the test. by-name packages should not worry about all-packages.nix.

Update pkgs/by-name/ne/newsraft/package.nix

Co-authored-by: IogaMaster <67164465+IogaMaster@users.noreply.github.com>
---
 pkgs/by-name/ne/newsraft/package.nix | 38 ++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ne/newsraft/package.nix

diff --git a/pkgs/by-name/ne/newsraft/package.nix b/pkgs/by-name/ne/newsraft/package.nix
new file mode 100644
index 000000000000..b18fcb43191b
--- /dev/null
+++ b/pkgs/by-name/ne/newsraft/package.nix
@@ -0,0 +1,38 @@
+{ lib
+, stdenv
+, fetchFromGitea
+, pkg-config
+, curl
+, expat
+, gumbo
+, ncurses
+, sqlite
+, yajl
+}:
+
+stdenv.mkDerivation rec {
+  pname = "newsraft";
+  version = "0.21";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "grisha";
+    repo = "newsraft";
+    rev = "newsraft-${version}";
+    hash = "sha256-vnLlozzPIk3F2U2ZvOClHnpmkXx4fc0pM1X4hFXM2Pg=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ curl expat gumbo ncurses sqlite yajl ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  meta = with lib; {
+    description = "Feed reader for terminal";
+    homepage = "https://codeberg.org/grisha/newsraft";
+    license = licenses.isc;
+    maintainers = with maintainers; [ arthsmn ];
+    mainProgram = "newsraft";
+    platforms = platforms.all;
+  };
+}
