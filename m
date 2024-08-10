From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems: mark windows as having shared libs
Date: Sat, 10 Aug 2024 00:37:17 +0000
Message-ID: <333571.patch.4b58abfb3727@nixpkgs.nixlore.dev>
In-Reply-To: <333571@nixpkgs.nixlore.dev>
References: <333571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333571/commits/4b58abfb372745dcdfd19ce9a2601a1b700e7a52
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 0b8aeda208e3..e8384a6938fc 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -179,7 +179,7 @@ let
       hasSharedLibraries = with final;
         (isAndroid || isGnu || isMusl                                  # Linux (allows multiple libcs)
          || isDarwin || isSunOS || isOpenBSD || isFreeBSD || isNetBSD  # BSDs
-         || isCygwin || isMinGW                                        # Windows
+         || isCygwin || isMinGW || isWindows                           # Windows
          || isWasm                                                     # WASM
         ) && !isStatic;
 
