From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] signal-desktop.webrtc: execute install hooks
Date: Sat, 24 May 2025 10:07:41 +0000
Message-ID: <410465.patch.380f1e2fee59@nixpkgs.nixlore.dev>
In-Reply-To: <410465@nixpkgs.nixlore.dev>
References: <410465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410465/commits/380f1e2fee59dc7a8d11fba3f033e4e406da9590
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
(cherry picked from commit 43a985240731a5244ac6283e3050f05a393195b4)
---
 pkgs/by-name/si/signal-desktop/webrtc.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/si/signal-desktop/webrtc.nix b/pkgs/by-name/si/signal-desktop/webrtc.nix
index 320a9ee0c156..ee4b81b0a7e4 100644
--- a/pkgs/by-name/si/signal-desktop/webrtc.nix
+++ b/pkgs/by-name/si/signal-desktop/webrtc.nix
@@ -74,7 +74,11 @@ stdenv.mkDerivation (finalAttrs: {
   ninjaFlags = [ "webrtc" ];
 
   installPhase = ''
+    runHook preInstall
+
     install -D obj/libwebrtc${stdenv.hostPlatform.extensions.staticLibrary} $out/lib/libwebrtc${stdenv.hostPlatform.extensions.staticLibrary}
+
+    runHook postInstall
   '';
 
   meta = {
