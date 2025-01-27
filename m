From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lomiri.lomiri-indicator-network: Disable parallel testing
Date: Mon, 27 Jan 2025 21:36:53 +0000
Message-ID: <377414.patch.26a572cff701@nixpkgs.nixlore.dev>
In-Reply-To: <377414@nixpkgs.nixlore.dev>
References: <377414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377414/commits/26a572cff701de94d09a2bdf798088a728a32335
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Involves >1 test spinning up & talking to D-Bus, likely cause of current Hydra failure:
https://hydra.nixos.org/build/287207255
---
 .../lomiri/services/lomiri-indicator-network/default.nix       | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/lomiri/services/lomiri-indicator-network/default.nix b/pkgs/desktops/lomiri/services/lomiri-indicator-network/default.nix
index 4cd9ea9e7db3..f07cd148290a 100644
--- a/pkgs/desktops/lomiri/services/lomiri-indicator-network/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-indicator-network/default.nix
@@ -108,6 +108,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
+  # Multiple tests spin up & speak to D-Bus, avoid cross-talk causing failures
+  enableParallelChecking = false;
+
   postInstall = ''
     substituteInPlace $out/etc/dbus-1/services/com.lomiri.connectivity1.service \
       --replace-fail '/bin/false' '${lib.getExe' coreutils "false"}'
