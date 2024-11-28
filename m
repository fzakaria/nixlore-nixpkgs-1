From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitscope.*: fix fhsenv version
Date: Thu, 28 Nov 2024 21:11:48 +0000
Message-ID: <359960.patch.463095e1f61d@nixpkgs.nixlore.dev>
In-Reply-To: <359960@nixpkgs.nixlore.dev>
References: <359960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359960/commits/463095e1f61daa8a000b33fb3bbcc38207274afd
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/bitscope/common.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/bitscope/common.nix b/pkgs/applications/science/electronics/bitscope/common.nix
index 6a024748daf2..7ea5e4b57a0d 100644
--- a/pkgs/applications/science/electronics/bitscope/common.nix
+++ b/pkgs/applications/science/electronics/bitscope/common.nix
@@ -57,6 +57,7 @@ let
     '';
   });
 in buildFHSEnv {
-  name = "${attrs.toolName}-${attrs.version}";
+  pname = attrs.toolName;
+  inherit (attrs) version;
   runScript = "${pkg.outPath}/bin/${attrs.toolName}";
 } // { inherit (pkg) meta name; }
