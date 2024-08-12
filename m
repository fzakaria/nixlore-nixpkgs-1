From: "Benjamin Manuel" <ben@benmanuel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix(kanata): add missing darwin dependencies
Date: Mon, 12 Aug 2024 21:49:24 +0000
Message-ID: <334243.patch.1e7d8ef596ad@nixpkgs.nixlore.dev>
In-Reply-To: <334243@nixpkgs.nixlore.dev>
References: <334243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334243/commits/1e7d8ef596adc04a633eb9ef155a86b8cf8fbc1f
X-GitHub-Login: bmanuel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/kanata/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/kanata/default.nix b/pkgs/tools/system/kanata/default.nix
index 4f25b78f8bb2..61a65bd35074 100644
--- a/pkgs/tools/system/kanata/default.nix
+++ b/pkgs/tools/system/kanata/default.nix
@@ -23,6 +23,7 @@ rustPlatform.buildRustPackage rec {
     else "sha256-9CXrOP6SI+sCD9Q94N8TlRB/h+F/l7t3zHbtVDqddS4=";
 
   buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.IOKit ];
+  nativeBuildInputs = lib.optionals stdenv.isDarwin [ darwin.DarwinTools ];
 
   buildFeatures = lib.optional withCmd "cmd";
 
@@ -37,6 +38,5 @@ rustPlatform.buildRustPackage rec {
     maintainers = with maintainers; [ bmanuel linj ];
     platforms = platforms.unix;
     mainProgram = "kanata";
-    broken = stdenv.isDarwin;
   };
 }
