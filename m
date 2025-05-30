From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/74] px4-gpsdrivers: run its real test suite
Date: Fri, 30 May 2025 07:00:22 +0000
Message-ID: <412266.patch.f9dd8c21be34@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/f9dd8c21be342f9fb9aa23779c92c2d2136b0920
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build-overhaul.patch already leaves tests/CMakeLists.txt's own
gps-parser-test/gps-time-test/gps-time-fallback-test/gps-ubx-test fully
wired (self-contained, no network, no special hardware) - just needed
doCheck.

8/8 tests pass.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/px/px4-gpsdrivers/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/px/px4-gpsdrivers/package.nix b/pkgs/by-name/px/px4-gpsdrivers/package.nix
index a5facef3b94b..d80392fbcd0a 100644
--- a/pkgs/by-name/px/px4-gpsdrivers/package.nix
+++ b/pkgs/by-name/px/px4-gpsdrivers/package.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  doCheck = true;
+
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
