From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] editline: enable sigstop
Date: Sat, 25 May 2024 18:47:46 +0000
Message-ID: <314657.patch.fda42f1beeda@nixpkgs.nixlore.dev>
In-Reply-To: <314657@nixpkgs.nixlore.dev>
References: <314657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314657/commits/fda42f1beeda22cfe110562f5da943420eb06a09
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SIGSTOP is send when a user presses CTRL-Z.
It will send the application to the background.
Without this option, ctrl-z will be ignored.
With this option, it's possible to suspend
editline-based applications such as Nix.
---
 pkgs/development/libraries/editline/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/editline/default.nix b/pkgs/development/libraries/editline/default.nix
index 4f891a24f1f0..e3c9ba32f392 100644
--- a/pkgs/development/libraries/editline/default.nix
+++ b/pkgs/development/libraries/editline/default.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  configureFlags = [ (lib.enableFeature true "sigstop") ];
+
   nativeBuildInputs = [ autoreconfHook ];
 
   outputs = [ "out" "dev" "man" "doc" ];
