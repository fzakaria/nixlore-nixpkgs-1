From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] uim: enableParallelBuilding = false
Date: Sat, 04 Jan 2025 19:25:54 +0000
Message-ID: <370949.patch.72a3f36080cc@nixpkgs.nixlore.dev>
In-Reply-To: <370949@nixpkgs.nixlore.dev>
References: <370949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370949/commits/72a3f36080cc001c1454801492d4acb85f68a231
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the time is wasted in autohell scripts anyays and it doesn't work: the
build fails to relink some objects.

Explicitly disable parallel building.
---
 pkgs/tools/inputmethods/uim/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/inputmethods/uim/default.nix b/pkgs/tools/inputmethods/uim/default.nix
index e8ebb749c097..c7d73bd0e266 100644
--- a/pkgs/tools/inputmethods/uim/default.nix
+++ b/pkgs/tools/inputmethods/uim/default.nix
@@ -181,6 +181,8 @@ stdenv.mkDerivation rec {
     export XDG_DATA_DIRS="${shared-mime-info}/share"
   '';
 
+  enableParallelBuilding = false;
+
   dontUseCmakeConfigure = true;
 
   meta = with lib; {
