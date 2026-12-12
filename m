From: "Callie Cameron" <callie@calliecameron.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix nixpkgs-vet failures in promptfont
Date: Sat, 12 Dec 2026 11:47:22 +0000
Message-ID: <601281.patch.94c15da13e2b@nixpkgs.nixlore.dev>
In-Reply-To: <601281@nixpkgs.nixlore.dev>
References: <601281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601281/commits/94c15da13e2bed677bd4666850cf2aa2d02d298d
X-GitHub-Login: calliecameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/promptfont/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pr/promptfont/package.nix b/pkgs/by-name/pr/promptfont/package.nix
index c1f1dc23efba..3301bfa74525 100644
--- a/pkgs/by-name/pr/promptfont/package.nix
+++ b/pkgs/by-name/pr/promptfont/package.nix
@@ -17,6 +17,9 @@ stdenvNoCC.mkDerivation {
     stripRoot = false;
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ installFonts ];
 
   outputs = [
