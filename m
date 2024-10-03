From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stellarium: use lib.getExe in tests.version for xvfb-run
Date: Thu, 03 Oct 2024 11:33:17 +0000
Message-ID: <346147.patch.e7be25251399@nixpkgs.nixlore.dev>
In-Reply-To: <346147@nixpkgs.nixlore.dev>
References: <346147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346147/commits/e7be25251399c8998665bf177459284bc7343279
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/astronomy/stellarium/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/astronomy/stellarium/default.nix b/pkgs/applications/science/astronomy/stellarium/default.nix
index 0089152c9d22..43a96a47a744 100644
--- a/pkgs/applications/science/astronomy/stellarium/default.nix
+++ b/pkgs/applications/science/astronomy/stellarium/default.nix
@@ -105,7 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
         tmpdir=$(mktemp -d)
 
         # stellarium can't be run in headless mode, therefore we need xvfb-run.
-        HOME="$tmpdir" ${xvfb-run}/bin/xvfb-run stellarium --version
+        HOME="$tmpdir" ${lib.getExe xvfb-run} stellarium --version
       '';
     };
     updateScript = gitUpdater { rev-prefix = "v"; };
