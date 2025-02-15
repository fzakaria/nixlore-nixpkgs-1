From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aliyun-cli: 3.0.211 -> 3.0.252
Date: Sat, 15 Feb 2025 18:19:59 +0000
Message-ID: <382384.patch.bc241eb40573@nixpkgs.nixlore.dev>
In-Reply-To: <382384@nixpkgs.nixlore.dev>
References: <382384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382384/commits/bc241eb4057336902e7689e55caba3b2b617f553
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/aliyun-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/al/aliyun-cli/package.nix b/pkgs/by-name/al/aliyun-cli/package.nix
index d4bcafbe1f10..f71e7018e9e4 100644
--- a/pkgs/by-name/al/aliyun-cli/package.nix
+++ b/pkgs/by-name/al/aliyun-cli/package.nix
@@ -8,17 +8,17 @@
 
 buildGoModule rec {
   pname = "aliyun-cli";
-  version = "3.0.211";
+  version = "3.0.252";
 
   src = fetchFromGitHub {
     owner = "aliyun";
     repo = "aliyun-cli";
     tag = "v${version}";
-    hash = "sha256-6msh6bGL++nXVzwwNW6fFZbkN40ieL+SpgRownIs9aE=";
+    hash = "sha256-BNoNO8HQQGkUTR2MfpolF+PRo7YgT0hUbi5n+zPst6c=";
     fetchSubmodules = true;
   };
 
-  vendorHash = "sha256-wHdSDBxDArVbD5+EgGcIpQ+NLg5BKXo2v3WM4ni1efc=";
+  vendorHash = "sha256-xwhq1UJ73Xxmt3NkpQMCrcl9N0F833N3/V+O+w1SVrQ=";
 
   subPackages = [ "main" ];
 
@@ -31,7 +31,7 @@ buildGoModule rec {
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   postInstall = ''
-    install -Dm755 $out/bin/main $out/bin/aliyun
+    mv $out/bin/main $out/bin/aliyun
   '';
 
   passthru.updateScript = nix-update-script { };
