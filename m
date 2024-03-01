From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] garage_0_8: mark broken on darwin
Date: Fri, 01 Mar 2024 20:53:41 +0000
Message-ID: <292653.patch.760d4d7af235@nixpkgs.nixlore.dev>
In-Reply-To: <292653@nixpkgs.nixlore.dev>
References: <292653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292653/commits/760d4d7af235aae83e2f494ca418cddf2e492c12
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream did not backport fixes for darwin build failures to 0.8.
users should be encouraged to upgrade.

(cherry picked from commit 5a930581457ee924d82142a993127d696694aef6)
---
 pkgs/tools/filesystems/garage/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index 4e7c91971b89..e34822845b40 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -93,6 +93,7 @@ rec {
     version = "0.8.5";
     sha256 = "sha256-YRxkjETSmI1dcHP9qTPLcOMqXx9B2uplVR3bBjJWn3I=";
     cargoSha256 = "sha256-VOcymlvqqQRdT1MFzRcMuD+Xo3fc3XTuRA12tW7ZjdI=";
+    broken = stdenv.isDarwin;
   };
 
   garage_0_8 = garage_0_8_5;
