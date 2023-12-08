From: "Elliot Cameron" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tabby: init at 0.6.0
Date: Fri, 08 Dec 2023 16:26:32 +0000
Message-ID: <272948.patch.ff4e032f0a80@nixpkgs.nixlore.dev>
In-Reply-To: <272948@nixpkgs.nixlore.dev>
References: <272948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272948/commits/ff4e032f0a80d116dc7232057710985bdb58a998
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/tabby/default.nix | 41 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/tools/tabby/default.nix

diff --git a/pkgs/development/tools/tabby/default.nix b/pkgs/development/tools/tabby/default.nix
new file mode 100644
index 000000000000..31c56fa61ad2
--- /dev/null
+++ b/pkgs/development/tools/tabby/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, fetchFromGitHub
+, cmake
+, git
+, openssl
+, pkg-config
+, protobuf
+, rustPlatform
+}:
+
+rustPlatform.buildRustPackage rec {
+  version = "0.6.0";
+  pname = "tabby";
+
+  src = fetchFromGitHub {
+    owner = "TabbyML";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-cZvfJMFsf7m8o5YKpsJpcrRmxJCQOFxrDzJZXMzVeFA=";
+    fetchSubmodules = true;
+  };
+
+  cargoHash = "sha256-iv8MpBfGGUFkjUZ9eAGq65vCy62VJQGTYIS0r9GRyfo=";
+
+  OPENSSL_NO_VENDOR = 1;
+
+  nativeBuildInputs = [ pkg-config protobuf git cmake ];
+
+  buildInputs = [ openssl ];
+
+  # Fails with:
+  # file cannot create directory: /var/empty/local/lib64/cmake/Llama
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Self-hosted AI coding assistant";
+    mainProgram = "tabby";
+    license = licenses.asl20;
+    maintainers = teams.deshaw.members;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17f81e7d4e36..9ecb8f99ecee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6472,6 +6472,8 @@ with pkgs;
 
   recyclarr = callPackage ../tools/video/recyclarr { };
 
+  tabby = callPackage ../development/tools/tabby { };
+
   tsduck = callPackage ../tools/video/tsduck { };
 
   turso-cli = callPackage ../development/tools/turso-cli {};
