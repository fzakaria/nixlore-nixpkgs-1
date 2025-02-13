From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] crystal: remove unused ffi flag from < 1.6.1
Date: Thu, 13 Feb 2025 12:10:02 +0000
Message-ID: <381734.patch.70d23021065a@nixpkgs.nixlore.dev>
In-Reply-To: <381734@nixpkgs.nixlore.dev>
References: <381734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381734/commits/70d23021065a53e0a6611e3922522f0e15277b8e
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 2386f0eabe2a..812d36a60181 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -178,9 +178,6 @@ let
 
       FLAGS = [
         "--single-module" # needed for deterministic builds
-      ] ++ lib.optionals (lib.versionAtLeast version "1.3.0" && lib.versionOlder version "1.6.1") [
-        # ffi is only used by the interpreter and its spec are broken on < 1.6.1
-        "-Dwithout_ffi"
       ];
 
       # This makes sure we don't keep depending on the previous version of
