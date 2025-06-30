From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/30] docs: Reason for cups.lib
Date: Mon, 30 Jun 2025 15:14:38 +0000
Message-ID: <421273.patch.7f2323e46379@nixpkgs.nixlore.dev>
In-Reply-To: <421273@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273/commits/7f2323e46379456b2a166b0cf870d6065e6bb7f7
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia-ide/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/th/theia-ide/package.nix b/pkgs/by-name/th/theia-ide/package.nix
index 5d562b322880..90f8fd333189 100644
--- a/pkgs/by-name/th/theia-ide/package.nix
+++ b/pkgs/by-name/th/theia-ide/package.nix
@@ -109,6 +109,10 @@ stdenv.mkDerivation rec {
     libX11
   ];
 
+  # Raw list from: (auto-)patchelf [--print-needed] ${electron}.bin
+  # Manually tuned using: auto-patchelf --paths . --libs <space-separated-lib-paths>
+  # Paths obtained using: `nix path-lib ./#`, and brace-expansions, printf of bash
+
   ## Needed for autoPatchelf hook for linking libs with binaries
   buildInputs = [
     # ffmpeg-headless.lib # Use bundled one
