From: "dakota-doordash" <dakota.baber@doordash.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-tools: pin go to 1.22
Date: Wed, 06 Mar 2024 02:30:48 +0000
Message-ID: <293629.patch.504b68395d3a@nixpkgs.nixlore.dev>
In-Reply-To: <293629@nixpkgs.nixlore.dev>
References: <293629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293629/commits/504b68395d3af2ff00f22486d1e8f3155139e96b
X-GitHub-Login: dakota-doordash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 386447caa130..b117ca2f7cdc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28094,7 +28094,9 @@ with pkgs;
 
   goverview = callPackage ../tools/security/goverview { };
 
-  go-tools = callPackage ../development/tools/go-tools { };
+  go-tools = callPackage ../development/tools/go-tools {
+    buildGoModule = buildGo122Module;
+  };
 
   gotest = callPackage ../development/tools/gotest { };
 
