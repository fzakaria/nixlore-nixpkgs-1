From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iterm2: Indicate sourceProvenance
Date: Mon, 24 Jun 2024 11:49:41 +0000
Message-ID: <322156.patch.5ac050295d49@nixpkgs.nixlore.dev>
In-Reply-To: <322156@nixpkgs.nixlore.dev>
References: <322156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322156/commits/5ac050295d497919b82cb6eda143d1d5534ecf0b
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the build is trivial and comes down to downloading and copying a
binary this should be indicated in `meta.sourceProvenance` and
`meta.hydraPlatforms` should be set to prevent Hydra from caching what
amounts to a copy of the upstream archive.
---
 pkgs/applications/terminal-emulators/iterm2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/terminal-emulators/iterm2/default.nix b/pkgs/applications/terminal-emulators/iterm2/default.nix
index 96e387e49123..efb55c2de422 100644
--- a/pkgs/applications/terminal-emulators/iterm2/default.nix
+++ b/pkgs/applications/terminal-emulators/iterm2/default.nix
@@ -37,8 +37,10 @@ stdenvNoCC.mkDerivation rec {
   meta = with lib; {
     description = "Replacement for Terminal and the successor to iTerm";
     homepage = "https://www.iterm2.com/";
+    hydraPlatforms = []; # The build is little more than copying the binary
     license = licenses.gpl2;
     maintainers = with maintainers; [ steinybot tricktron ];
     platforms = [ "x86_64-darwin" "aarch64-darwin" ];
+    sourceProvenance = [ sourceTypes.binaryNativeCode ];
   };
 }
