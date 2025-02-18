From: "L-Trump" <ltrump@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] easytier: fix build
Date: Tue, 18 Feb 2025 11:13:30 +0000
Message-ID: <383078.patch.786885dcc2cd@nixpkgs.nixlore.dev>
In-Reply-To: <383078@nixpkgs.nixlore.dev>
References: <383078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383078/commits/786885dcc2cd8c48554dfad0550a23b54ddb4255
X-GitHub-Login: L-Trump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easytier/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ea/easytier/package.nix b/pkgs/by-name/ea/easytier/package.nix
index ba56c33b08f8..954b1f4d2aaf 100644
--- a/pkgs/by-name/ea/easytier/package.nix
+++ b/pkgs/by-name/ea/easytier/package.nix
@@ -24,7 +24,10 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-U2ZK9GlfTjXsA7Fjd288YDlqSZNl3vHryLG1FE/GH5c=";
 
-  nativeBuildInputs = [ protobuf ];
+  nativeBuildInputs = [
+    protobuf
+    rustPlatform.bindgenHook
+  ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.apple_sdk.frameworks.Security
