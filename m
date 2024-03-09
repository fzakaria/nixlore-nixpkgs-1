From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ovn/ovn-lts: disable tests
Date: Sat, 09 Mar 2024 03:50:42 +0000
Message-ID: <294417.patch.7dd3927034cb@nixpkgs.nixlore.dev>
In-Reply-To: <294417@nixpkgs.nixlore.dev>
References: <294417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294417/commits/7dd3927034cb7625a45a531279830e2b7479b2fa
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable tests that are failing due to networking issues. There doesn't
appear to be a way to disable individual tests short of patching them
out. This can be revisited at a later time, but let's move the
security fix forward.
---
 pkgs/by-name/ov/ovn/generic.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ov/ovn/generic.nix b/pkgs/by-name/ov/ovn/generic.nix
index 0dfe1f80d653..a584a9ce15f3 100644
--- a/pkgs/by-name/ov/ovn/generic.nix
+++ b/pkgs/by-name/ov/ovn/generic.nix
@@ -60,7 +60,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  doCheck = true;
+  # disable tests due to networking issues and because individual tests can't be skipped easily
+  doCheck = false;
 
   nativeCheckInputs = [
     gnused
