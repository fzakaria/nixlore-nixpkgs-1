From: "Janus Troelsen" <ysangkok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Don't jailbreak servant on GHC 9.4
Date: Fri, 12 Jan 2024 19:35:05 +0000
Message-ID: <280565.patch.5f87c36db002@nixpkgs.nixlore.dev>
In-Reply-To: <280565@nixpkgs.nixlore.dev>
References: <280565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280565/commits/5f87c36db002b0ad8d38e12e2ce72cf8596e6b8b
X-GitHub-Login: ysangkok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that the common configuration uses a newer version, no need for these jailbreaks.
---
 .../haskell-modules/configuration-ghc-9.4.x.nix           | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index d62712f46811..bb778eba8e76 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -94,14 +94,6 @@ in {
   # https://github.com/mokus0/th-extras/issues/18
   th-extras = doJailbreak super.th-extras;
 
-  # requires newer versions to work with GHC 9.4
-  servant = doJailbreak super.servant;
-  servant-server = doJailbreak super.servant-server;
-  servant-auth = doJailbreak super.servant-auth;
-  servant-auth-swagger = doJailbreak super.servant-auth-swagger;
-  servant-swagger = doJailbreak super.servant-swagger;
-  servant-client-core = doJailbreak super.servant-client-core;
-  servant-client = doJailbreak super.servant-client;
   # https://github.com/kowainik/relude/issues/436
   relude = dontCheck super.relude;
 
