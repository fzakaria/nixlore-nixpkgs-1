From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/40] darwin."10.13.6".configd: Adopt
Date: Fri, 08 Dec 2023 22:33:46 +0000
Message-ID: <273017.patch.bbd47d11ff13@nixpkgs.nixlore.dev>
In-Reply-To: <273017@nixpkgs.nixlore.dev>
References: <273017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273017/commits/bbd47d11ff13a3e9292921253c4bd09b76767339
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/configd/default.nix       | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/configd/default.nix b/pkgs/os-specific/darwin/apple-source-releases/configd/default.nix
index 998bc867e757..accb210ea7a3 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/configd/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/configd/default.nix
@@ -10,8 +10,6 @@ let
   '';
 in
 appleDerivation' stdenv {
-  meta.broken = stdenv.cc.nativeLibc;
-
   nativeBuildInputs = lib.optionals (!headersOnly) [ bootstrap_cmds ];
   buildInputs = lib.optionals (!headersOnly) [ privateHeaders launchd ppp xpc IOKit eap8021x ];
 
@@ -181,4 +179,9 @@ appleDerivation' stdenv {
     mkdir -p $out/Library/Frameworks/
     mv SystemConfiguration.fproj/SystemConfiguration.framework $out/Library/Frameworks
   '';
+
+  meta = {
+    broken = stdenv.cc.nativeLibc;
+    maintainers = with lib.maintainers; [ toonn ];
+  };
 }
