From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tmpi: fix cross eval
Date: Thu, 05 Sep 2024 08:17:46 +0000
Message-ID: <339736.patch.f8525d8a8e3e@nixpkgs.nixlore.dev>
In-Reply-To: <339736@nixpkgs.nixlore.dev>
References: <339736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339736/commits/f8525d8a8e3e63fc98f7fa9532de713a488f1c14
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmpi/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tm/tmpi/package.nix b/pkgs/by-name/tm/tmpi/package.nix
index f61af72dc0f2..3282d9114de2 100644
--- a/pkgs/by-name/tm/tmpi/package.nix
+++ b/pkgs/by-name/tm/tmpi/package.nix
@@ -22,7 +22,8 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [ mpi mpich reptyr tmux ];
 
-  buildInputs = [ autoconf makeWrapper ];
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ autoconf ];
 
   installPhase = ''
     runHook preInstall
