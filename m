From: "Philipp Woelfel" <philipp.woelfel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pizauth: init at 1.0.5
Date: Fri, 06 Sep 2024 06:01:31 +0000
Message-ID: <339991.patch.73a47a6e0877@nixpkgs.nixlore.dev>
In-Reply-To: <339991@nixpkgs.nixlore.dev>
References: <339991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339991/commits/73a47a6e0877705a91f695d836b37e8741e2e615
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pizauth/default.nix | 18 ++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/tools/misc/pizauth/default.nix

diff --git a/pkgs/tools/misc/pizauth/default.nix b/pkgs/tools/misc/pizauth/default.nix
new file mode 100644
index 000000000000..7fffffb9c337
--- /dev/null
+++ b/pkgs/tools/misc/pizauth/default.nix
@@ -0,0 +1,18 @@
+{ lib, fetchurl, rustPlatform }:
+rustPlatform.buildRustPackage rec {
+  pname = "pizauth";
+  version = "1.0.5";
+  src = fetchurl {
+    url = "https://tratt.net/laurie/src/${pname}/releases/${pname}-${version}.tgz";
+    hash = "sha256-fXvzltoY1sHdJ2u7WM1Qp/cMSYQ/o1P6LT5Deo+HnJU=";
+  };
+  cargoHash = "sha256-Lp5ovkQKShgT7EFvQ+5KE3eQWJEQAL68Bk1d+wUo+bc=";
+
+  meta = with lib; {
+    description = "A simple program for requesting, showing, and refreshing OAuth2 access tokens.";
+    homepage = "https://tratt.net/laurie/src/pizauth/";
+    license = with licenses; [ asl20 mit ];
+    maintainers = [ maintainers.pwoelfel ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e69ca4d78f5b..8256dfc6bb9d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11458,6 +11458,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  pizauth = callPackage ../tools/misc/pizauth { };
+
   pk2cmd = callPackage ../tools/misc/pk2cmd { };
 
   plantuml = callPackage ../tools/misc/plantuml { };
