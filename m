From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] aws-signing-helper: 1.3.0 -> 1.4.0
Date: Wed, 04 Dec 2024 23:27:13 +0000
Message-ID: <361907.patch.d01ff436dce8@nixpkgs.nixlore.dev>
In-Reply-To: <361907@nixpkgs.nixlore.dev>
References: <361907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361907/commits/d01ff436dce83cb6a0fd258682aee9410f2ccef1
X-GitHub-Login: pandanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-signing-helper/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/aw/aws-signing-helper/package.nix b/pkgs/by-name/aw/aws-signing-helper/package.nix
index 9b84191ed9d5..3b9ee9e1b363 100644
--- a/pkgs/by-name/aw/aws-signing-helper/package.nix
+++ b/pkgs/by-name/aw/aws-signing-helper/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule rec {
   pname = "aws-signing-helper";
-  version = "1.3.0";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "rolesanywhere-credential-helper";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-vY8ZJnNV5xt8qxp2sCLYoavcggjS/+LHJysREtCgCJE=";
+    rev = "v${version}";
+    hash = "sha256-CIUhO+5gMIknB3NwYwaBbtZEkW2x/U2Bi9Qbqn9bLuc=";
   };
   vendorHash = "sha256-QKKgBIocJoGbfs78PxNBLBi4KTDPtSuhzvsb6OBhNWQ=";
 
@@ -23,8 +23,6 @@ buildGoModule rec {
     runHook postCheck
   '';
 
-  nativeBuildInputs = [ bash ];
-
   postInstall = ''
     mv $out/bin/rolesanywhere-credential-helper $out/bin/aws_signing_helper
   '';
