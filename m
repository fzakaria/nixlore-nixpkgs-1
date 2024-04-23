From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/71] lightgbm: mark as broken when cudaSupport is true
Date: Tue, 23 Apr 2024 03:54:55 +0000
Message-ID: <306172.patch.cd0ba5b0135b@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/cd0ba5b0135b15186fe7e3591707bc05cfb4ec27
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/lightgbm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/lightgbm/default.nix b/pkgs/development/libraries/lightgbm/default.nix
index 4aa28f6461e1..bedd80641613 100644
--- a/pkgs/development/libraries/lightgbm/default.nix
+++ b/pkgs/development/libraries/lightgbm/default.nix
@@ -149,6 +149,8 @@ stdenv.mkDerivation rec {
     mainProgram = "lightgbm";
     homepage = "https://github.com/microsoft/LightGBM";
     license = licenses.mit;
+    # Unfortunately, lightgbm doesn't compile when CUDA support is enabled.
+    broken = cudaSupport;
     platforms = platforms.unix;
     maintainers = with maintainers; [ nviets ];
   };
