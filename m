From: "jecaro" <jeancharles.quillet@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] id3: init at 0.81
Date: Tue, 17 Sep 2024 20:47:40 +0000
Message-ID: <342634.patch.84c96dc458e2@nixpkgs.nixlore.dev>
In-Reply-To: <342634@nixpkgs.nixlore.dev>
References: <342634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342634/commits/84c96dc458e26195b2362b06ccd5302321ebee73
X-GitHub-Login: jecaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/squell/id3/releases/tag/0.81
---
 pkgs/by-name/id/id3/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/id/id3/package.nix

diff --git a/pkgs/by-name/id/id3/package.nix b/pkgs/by-name/id/id3/package.nix
new file mode 100644
index 000000000000..e0cd063141c5
--- /dev/null
+++ b/pkgs/by-name/id/id3/package.nix
@@ -0,0 +1,31 @@
+{
+  fetchFromGitHub,
+  lib,
+  libiconv,
+  stdenv,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "id3";
+  version = "0.81";
+
+  src = fetchFromGitHub {
+    owner = "squell";
+    repo = "id3";
+    rev = version;
+    hash = "sha256-+h1wwgTB7CpbjyUAK+9BNRhmy83D+1I+cZ70E1m3ENk=";
+  };
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
+
+  makeFlags = [ "prefix=$(out)" ];
+
+  meta = {
+    description = "Portable command-line mass tagger";
+    homepage = "https://squell.github.io/id3/";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ jecaro ];
+    platforms = lib.platforms.unix;
+    mainProgram = "id3";
+  };
+}
