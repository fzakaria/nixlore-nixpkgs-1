From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] isa-l: mark as broken on aarch64-darwin
Date: Mon, 06 Jan 2025 16:21:49 +0000
Message-ID: <371486.patch.d230a4e059c3@nixpkgs.nixlore.dev>
In-Reply-To: <371486@nixpkgs.nixlore.dev>
References: <371486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371486/commits/d230a4e059c38b05dc46aeb18a0dd4bbcab436cb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isa-l/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/is/isa-l/package.nix b/pkgs/by-name/is/isa-l/package.nix
index 587ba745ad97..29248952f91b 100644
--- a/pkgs/by-name/is/isa-l/package.nix
+++ b/pkgs/by-name/is/isa-l/package.nix
@@ -94,5 +94,10 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/intel/isa-l/releases/tag/v${finalAttrs.version}";
     maintainers = with lib.maintainers; [ jbedo ];
     platforms = lib.platforms.all;
+    badPlatforms = [
+      # <instantiation>:4:26: error: unexpected token in argument list
+      #  movk x7, p4_low_b1, lsl 16
+      "aarch64-darwin"
+    ];
   };
 })
