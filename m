From: "Jachym Putta" <jachym.putta@yale.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dailies: init at 0.1.0
Date: Fri, 18 Apr 2025 21:04:41 +0000
Message-ID: <399856.patch.7d1779687952@nixpkgs.nixlore.dev>
In-Reply-To: <399856@nixpkgs.nixlore.dev>
References: <399856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399856/commits/7d17796879525ad2e9a6259dd9b282ef96aa5ca9
X-GitHub-Login: JachymPutta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     |  6 +++++
 pkgs/by-name/da/dailies/package.nix | 34 +++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/da/dailies/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 80fdde839a7c..4020ed1d6f9a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10775,6 +10775,12 @@
     github = "jacg";
     githubId = 2570854;
   };
+  JachymPutta = {
+    email = "jachym.putta@gmail.com";
+    github = "JachymPutta";
+    githubId = 67414100;
+    name = "Jachym Putta";
+  };
   jackcres = {
     email = "crespomerchano@gmail.com";
     github = "omarcresp";
diff --git a/pkgs/by-name/da/dailies/package.nix b/pkgs/by-name/da/dailies/package.nix
new file mode 100644
index 000000000000..ab126bda6876
--- /dev/null
+++ b/pkgs/by-name/da/dailies/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  darwin,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "dailies";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "JachymPutta";
+    repo = "dailies";
+    rev = "66938203c644a54adcc1dbbe44ad37d348f3e986";
+    hash = "sha256-hT+tffJ4F4VfblfYmb1o0hl5EZjU/QOgDYudKS8EvJg=";
+  };
+
+  nativeBuildInputs = lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.CoreFoundation
+    darwin.apple_sdk.frameworks.Security
+  ];
+
+  cargoHash = "sha256-R8r6YFo0Ih7esJl/OpcNNmmmB9pGxOXCc+3/ZivaWSw=";
+
+  meta = with lib; {
+    description = "Daily journaling in plain markdown";
+    homepage = "https://github.com/JachymPutta/dailies";
+    license = licenses.mit;
+    maintainers = with maintainers; [ JachymPutta ];
+    platforms = platforms.unix;
+  };
+}
