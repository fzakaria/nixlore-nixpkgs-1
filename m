From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-du: 1.2.1 -> 1.2.2
Date: Sat, 22 Feb 2025 19:45:38 +0000
Message-ID: <384318.patch.5fd9608ed4d8@nixpkgs.nixlore.dev>
In-Reply-To: <384318@nixpkgs.nixlore.dev>
References: <384318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384318/commits/5fd9608ed4d8b0fce91d56aedd75feb7a4c0269d
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lix support

Co-Authored-By: ethancedwards8
---
 pkgs/tools/package-management/nix-du/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/nix-du/default.nix b/pkgs/tools/package-management/nix-du/default.nix
index 98693d50128d..bd15202c0f91 100644
--- a/pkgs/tools/package-management/nix-du/default.nix
+++ b/pkgs/tools/package-management/nix-du/default.nix
@@ -13,17 +13,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "nix-du";
-  version = "1.2.1";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = "symphorien";
     repo = "nix-du";
-    rev = "v${version}";
-    sha256 = "sha256-WImnfkBU17SFQG1DzVUdsNq3hkiISNjAVZr2xGbgwHg=";
+    tag = "v${version}";
+    hash = "sha256-RkGPXjog2XR3ISlWMQZ1rzy3SwE5IPAKP09FIZ6LwkM=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-HUyqkO9uPrfqTCljJzKfQ5sRCh4uj8XL4wSkwmc/Z8A=";
+  cargoHash = "sha256-rrBFgE3Tz68gBQbz006RSdsqacSZqON78NM4FNi+wrk=";
 
   doCheck = true;
   nativeCheckInputs = [
@@ -49,5 +49,6 @@ rustPlatform.buildRustPackage rec {
     maintainers = [ maintainers.symphorien ];
     platforms = platforms.unix;
     mainProgram = "nix-du";
+    changelog = "https://github.com/symphorien/nix-du/blob/v${version}/CHANGELOG.md";
   };
 }
