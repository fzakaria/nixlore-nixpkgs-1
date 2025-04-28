From: "Slava Gorbunov" <y.gorbunov@vk.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orca-slicer: build i18n files
Date: Mon, 28 Apr 2025 18:45:56 +0000
Message-ID: <402595.patch.b076b6aec64e@nixpkgs.nixlore.dev>
In-Reply-To: <402595@nixpkgs.nixlore.dev>
References: <402595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402595/commits/b076b6aec64ed35cacceab0778440aa5e35709bc
X-GitHub-Login: sgrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orca-slicer/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index ac79481e65e6..14887e24ae25 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -199,6 +199,9 @@ stdenv.mkDerivation (finalAttrs: {
     "-Wno-dev"
   ];
 
+  # Generate translation files
+  postBuild = "( cd .. && ./run_gettext.sh )";
+
   preFixup = ''
     gappsWrapperArgs+=(
       --prefix LD_LIBRARY_PATH : "$out/lib:${
