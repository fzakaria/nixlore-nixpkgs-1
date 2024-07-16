From: "schnow265" <thesnowbox@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] goread: init at 1.6.5
Date: Tue, 16 Jul 2024 16:37:40 +0000
Message-ID: <327694.patch.805cdc576a8a@nixpkgs.nixlore.dev>
In-Reply-To: <327694@nixpkgs.nixlore.dev>
References: <327694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327694/commits/805cdc576a8a30f648d211c2de7ec49a8ab9c299
X-GitHub-Login: schnow265
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    |  6 ++++++
 pkgs/by-name/go/goread/package.nix | 26 ++++++++++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/go/goread/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 71b77206588d..4e8c1a100bd2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18050,6 +18050,12 @@
     githubId = 70169773;
     name = "Tarun Chinmai Sekar";
   };
+  schnow265 = {
+    email = "thesnowbox@icloud.com";
+    github = "schnow265";
+    githubId = 57457177;
+    name = "Luca Scalet";
+  };
   schmitthenner = {
     email = "development@schmitthenner.eu";
     github = "fkz";
diff --git a/pkgs/by-name/go/goread/package.nix b/pkgs/by-name/go/goread/package.nix
new file mode 100644
index 000000000000..e0d8c424587d
--- /dev/null
+++ b/pkgs/by-name/go/goread/package.nix
@@ -0,0 +1,26 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "goread";
+  version = "1.6.5";
+
+  src = fetchFromGitHub {
+    owner = "TypicalAM";
+    repo = "goread";
+    rev = "v${version}";
+    hash = "sha256-SRVXcdgtRpWqvO28CnUcx40nFJnG+Hd94Ezgaj5xK6A=";
+  };
+
+  vendorHash = "sha256-/kxEnw8l9S7WNMcPh1x7xqiQ3L61DSn6DCIvJlyrip0=";
+
+  env.TEST_OFFLINE_ONLY = 1;
+
+  meta = {
+    description = "Beautiful program to read your RSS/Atom feeds right in the terminal";
+    homepage = "https://github.com/TypicalAM/goread";
+    changelog = "https://github.com/TypicalAM/goread/releases/tag/v${version}";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "goread";
+    maintainers = with lib.maintainers; [ schnow265 ];
+  };
+}
