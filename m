From: "Heinz Deinhart" <heinz@nix.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ddnet: 18.4 -> 18.6 (remove commented out patch)
Date: Sun, 06 Oct 2024 18:33:01 +0000
Message-ID: <346915.patch.93b0eb60e053@nixpkgs.nixlore.dev>
In-Reply-To: <346915@nixpkgs.nixlore.dev>
References: <346915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346915/commits/93b0eb60e053bffce2985f2aabe3348e5085c1b1
X-GitHub-Login: atemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ddnet/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/games/ddnet/default.nix b/pkgs/games/ddnet/default.nix
index f899cdf8ddc1..78583f133064 100644
--- a/pkgs/games/ddnet/default.nix
+++ b/pkgs/games/ddnet/default.nix
@@ -92,13 +92,6 @@ stdenv.mkDerivation rec {
     Security
   ]);
 
-#  patches = [
-#    (fetchpatch {
-#      url = "https://github.com/ddnet/ddnet/pull/8517/commits/c840bf45016a30e629f7684df5fab5d07b2c70d5.patch";
-#      hash = "sha256-UG7pi0Xh/nAHFEF1RIyNZLewF+NFilTLARbV5oUlftc=";
-#    })
-#  ];
-
   postPatch = ''
     substituteInPlace src/engine/shared/storage.cpp \
       --replace /usr/ $out/
