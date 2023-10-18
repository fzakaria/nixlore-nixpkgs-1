From: "Mikael Fangel" <34864484+MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncat: init at 3.5.0
Date: Wed, 18 Oct 2023 19:16:35 +0000
Message-ID: <261889.patch.e3ae3bc2edc1@nixpkgs.nixlore.dev>
In-Reply-To: <261889@nixpkgs.nixlore.dev>
References: <261889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261889/commits/e3ae3bc2edc156385e25053a4b85984d3c98d089
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>
---
 pkgs/by-name/sy/syncat/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/sy/syncat/package.nix

diff --git a/pkgs/by-name/sy/syncat/package.nix b/pkgs/by-name/sy/syncat/package.nix
new file mode 100644
index 000000000000..5dd0bd7d8966
--- /dev/null
+++ b/pkgs/by-name/sy/syncat/package.nix
@@ -0,0 +1,29 @@
+{ lib, rustPlatform, fetchFromGitHub, openssl, libgit2, pkg-config }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "syncat";
+  version = "3.5.0";
+
+  src = fetchFromGitHub {
+    owner = "foxfriends";
+    repo = "syncat";
+    rev = version;
+    hash = "sha256-SC3sAJLi//ZSITReiBjmloxhJ71BKtmseFnw7byoZm4=";
+  };
+
+  cargoHash = "sha256-rQ3nQn8gZKxp8OcDoqJSZi5KG7JNWaDXNIgcV/rDtlY=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl libgit2 ];
+
+  # Disabled because there currently is no tests
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Syntax aware cat utility";
+    homepage = "https://github.com/foxfriends/syncat";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ mikaelfangel ];
+    mainProgram = "syncat";
+  };
+}
