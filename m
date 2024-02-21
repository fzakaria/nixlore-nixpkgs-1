From: "Ethan Turkeltaub" <ethan.turkeltaub@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] credo: ensure `preInstall` and `postInstall` are run
Date: Wed, 21 Feb 2024 15:07:15 +0000
Message-ID: <290445.patch.421f5decfbdc@nixpkgs.nixlore.dev>
In-Reply-To: <290445@nixpkgs.nixlore.dev>
References: <290445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290445/commits/421f5decfbdcf94bbc01a752a4aebb38b42bb8c9
X-GitHub-Login: ethnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/credo/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/beam-modules/credo/default.nix b/pkgs/development/beam-modules/credo/default.nix
index be8641ad68db..76a82ded443d 100644
--- a/pkgs/development/beam-modules/credo/default.nix
+++ b/pkgs/development/beam-modules/credo/default.nix
@@ -34,10 +34,14 @@ beamPackages.mixRelease rec {
   };
 
   installPhase = ''
+    runHook preInstall
+
     mix escript.build
 
     mkdir -p $out/bin
     mv ./credo $out/bin
+
+    runHook postInstall
   '';
 
   preFixup = ''
