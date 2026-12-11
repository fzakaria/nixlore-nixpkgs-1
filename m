From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] gomi: 1.13.0 -> 1.14.1
Date: Fri, 11 Dec 2026 15:52:56 +0000
Message-ID: <600860.patch.8c0b3dbdbfae@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/8c0b3dbdbfae495abbc0ec56f5dd26b6c578498c
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomi/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gomi/package.nix b/pkgs/by-name/go/gomi/package.nix
index 136774c8da30..70ed3a91c9cc 100644
--- a/pkgs/by-name/go/gomi/package.nix
+++ b/pkgs/by-name/go/gomi/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "gomi";
-  version = "1.13.0";
+  version = "1.14.1";
 
   src = fetchFromGitHub {
     owner = "babarot";
     repo = "gomi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iJidB0NX0bifGsh8q7HM5J2mOP9/1OU5H8c8wP+vnI8=";
+    hash = "sha256-sf4zjyagdgo39rVXqGn7YvVP3SBbtwTX1dc47eWZpv8=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -24,12 +24,12 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-V2K9N7lbQuhk2bbRO0rGr3D/EV5Z34u2N8qbW4OhfwI=";
+  vendorHash = "sha256-NkrLUwxk57WsF9vWZqMFDX6DeBOA7gkNEIdFMsW1Iy0=";
 
   subPackages = [ "." ];
 
   # Add version information fetched from the repository to ldflags.
-  # https://github.com/babarot/gomi/blob/v1.13.0/.goreleaser.yaml#L20-L22
+  # https://github.com/babarot/gomi/blob/v1.14.1/.goreleaser.yaml#L20-L22
   ldflags = [
     "-X main.version=v${finalAttrs.version}"
   ];
