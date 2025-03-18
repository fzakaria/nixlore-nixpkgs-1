From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.rocfft: remove myself as maintainer
Date: Tue, 18 Mar 2025 19:56:59 +0000
Message-ID: <391061.patch.a1fde977d927@nixpkgs.nixlore.dev>
In-Reply-To: <391061@nixpkgs.nixlore.dev>
References: <391061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391061/commits/a1fde977d927cd5c6979deffaa991c4d48372855
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workarounds I originally added to support building in hydra are no
longer necessary and have been removed, so I'm no longer interested in
maintaining this.
---
 pkgs/development/rocm-modules/6/rocfft/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/6/rocfft/default.nix b/pkgs/development/rocm-modules/6/rocfft/default.nix
index 92f51a161a48..c8af11ad4d51 100644
--- a/pkgs/development/rocm-modules/6/rocfft/default.nix
+++ b/pkgs/development/rocm-modules/6/rocfft/default.nix
@@ -167,7 +167,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "FFT implementation for ROCm";
     homepage = "https://github.com/ROCm/rocFFT";
     license = with licenses; [ mit ];
-    maintainers = with maintainers; [ kira-bruneau ] ++ teams.rocm.members;
+    maintainers = teams.rocm.members;
     platforms = platforms.linux;
     broken =
       versions.minor finalAttrs.version != versions.minor stdenv.cc.version
