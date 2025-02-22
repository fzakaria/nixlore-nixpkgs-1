From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-workspace: 1.8.0 -> 1.9.0
Date: Sat, 22 Feb 2025 02:34:09 +0000
Message-ID: <384126.patch.50bd78f8b75b@nixpkgs.nixlore.dev>
In-Reply-To: <384126@nixpkgs.nixlore.dev>
References: <384126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384126/commits/50bd78f8b75bab99cf81776fd767ee636eca759f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-workspace/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-workspace/package.nix b/pkgs/by-name/gi/git-workspace/package.nix
index c22b4413ec76..efab397d2f5f 100644
--- a/pkgs/by-name/gi/git-workspace/package.nix
+++ b/pkgs/by-name/gi/git-workspace/package.nix
@@ -9,22 +9,30 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "git-workspace";
-  version = "1.8.0";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "orf";
     repo = "git-workspace";
     tag = "v${version}";
-    hash = "sha256-sS452PCX2G49Q5tnScG+ySkUAhFctGsGZrMvQXL7WkY=";
+    hash = "sha256-SeE8O48lzqJSg8rfmIgsUcGPbquo2OvK3OUUBG21ksc=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-iYT45iqKmx+t+xImbQuSv/nAvaiLNrLLqbe8zKAF4Jw=";
+  cargoHash = "sha256-CaHZivayZNuCi8vID8Qr5j/Ed+GGdNu+7NznvsCb3j0=";
 
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ openssl ];
 
+  checkFlags = [
+    # integration tests, need docker
+    # https://rust.testcontainers.org/system_requirements/docker/
+    "--skip=test_archive_command"
+    "--skip=test_fetch_and_run_commands"
+    "--skip=test_update_command"
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
