From: "Gabriella Gonzalez" <Gabriel439@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] Improve error message
Date: Sat, 20 Jan 2024 19:31:11 +0000
Message-ID: <282401.patch.6c013e3051f6@nixpkgs.nixlore.dev>
In-Reply-To: <282401@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401/commits/6c013e3051f6206890a8f5af672a39642ec9e32d
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… as suggested by @roberth

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 nixos/lib/testing/nodes.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index 605577666235..aaf996c325d5 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -29,7 +29,7 @@ let
         supportedHosts = lib.concatStringsSep ", " (lib.attrNames hostToGuest);
 
         message =
-          "Unsupported non-Linux host system: ${hostPlatform.system}, supported: ${supportedHosts}";
+          "NixOS Test: don't know which VM guest system to pair with VM host system: ${hostPlatform.system}. Perhaps you intended to run the tests on a Linux host, or one of the following systems that may run NixOS tests: ${supportedHosts}";
       in
         hostToGuest.${hostPlatform.system} or (throw message);
 
