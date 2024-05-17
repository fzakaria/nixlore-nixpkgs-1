From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kamailio: fix test src
Date: Fri, 17 May 2024 21:08:43 +0000
Message-ID: <312519.patch.da4927ffa877@nixpkgs.nixlore.dev>
In-Reply-To: <312519@nixpkgs.nixlore.dev>
References: <312519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312519/commits/da4927ffa8771191185eda59d82424939a655e90
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sip/kamailio/test-kamailio-bin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sip/kamailio/test-kamailio-bin/default.nix b/pkgs/servers/sip/kamailio/test-kamailio-bin/default.nix
index 5d6eea600959..7fc6d0fd9b02 100644
--- a/pkgs/servers/sip/kamailio/test-kamailio-bin/default.nix
+++ b/pkgs/servers/sip/kamailio/test-kamailio-bin/default.nix
@@ -3,8 +3,8 @@
 stdenv.mkDerivation {
   name = "kamailio-bin-test";
   meta.timeout = 60;
-  src = ./.;
 
+  dontUnpack = true;
   dontInstall = true;
 
   buildPhase = ''
