From: "willemml" <willem@leit.so>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hishtory: v215 -> v251
Date: Mon, 13 Nov 2023 09:09:07 +0000
Message-ID: <267179.patch.952b3939ca56@nixpkgs.nixlore.dev>
In-Reply-To: <267179@nixpkgs.nixlore.dev>
References: <267179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267179/commits/952b3939ca56c17dfaa6e19463efe3da4accc605
X-GitHub-Login: willemml
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/hishtory/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/shells/hishtory/default.nix b/pkgs/shells/hishtory/default.nix
index 1d5256e401ac..7e8bbde409ba 100644
--- a/pkgs/shells/hishtory/default.nix
+++ b/pkgs/shells/hishtory/default.nix
@@ -5,20 +5,20 @@
 
 buildGoModule rec {
   pname = "hishtory";
-  version = "0.215";
+  version = "0.251";
 
   src = fetchFromGitHub {
     owner = "ddworken";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-XDxAzMQjtCfufWnEO5NXP8Zv823a85qYhkZcEZKxIXs=";
+    hash = "sha256-as7OO14S2ia9ty/HRP35Zw9EOvFxBQeCzCluDWo/VnI=";
   };
 
-  vendorHash = "sha256-aXHqPk8iBMbe0NlsY3ZR7iozBGCAKlOOQ23FAD/5hL8=";
+  vendorHash = "sha256-HzHLGrPXUSkyt2Dr7tLjfJrbg/EPBHkljoXIlPWIppU=";
 
-  ldflags = [ "-X github.com/ddworken/hishtory/client/lib.Version=${version}" ];
+  ldflags = [ "-s -w -X github.com/ddworken/hishtory/client/lib.Version=${version} -extldflags '-static'" ];
 
-  excludedPackages = [ "backend/server" ];
+  excludedPackages = [ "backend/server" "client" ];
 
   postInstall = ''
     mkdir -p $out/share/hishtory
@@ -34,4 +34,3 @@ buildGoModule rec {
     maintainers = with maintainers; [ Enzime ];
   };
 }
-
