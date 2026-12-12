From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] urn: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 08:48:54 +0000
Message-ID: <601199.patch.689c92a407a4@nixpkgs.nixlore.dev>
In-Reply-To: <601199@nixpkgs.nixlore.dev>
References: <601199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601199/commits/689c92a407a42bd89aa2d387cae9a84ce15a90e5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urn/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ur/urn/package.nix b/pkgs/by-name/ur/urn/package.nix
index 53b1b2c1fcb0..74460a2166e8 100644
--- a/pkgs/by-name/ur/urn/package.nix
+++ b/pkgs/by-name/ur/urn/package.nix
@@ -44,7 +44,13 @@ stdenv.mkDerivation {
     hash = "sha256-/rJpjLiozlOWES75I3CpJjLc3iPvRDMeKx5chdrIlFk=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    urn-rt # Lua runs bin/urn.lua during the build
+  ];
   # Any packages that depend on the compiler have a transitive
   # dependency on the Urn runtime support.
   propagatedBuildInputs = [ urn-rt ];
