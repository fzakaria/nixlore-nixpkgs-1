From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunar-with-plugins: fix wrapper meta inheritance
Date: Sat, 26 Apr 2025 11:54:42 +0000
Message-ID: <402007.patch.9684de69b0d3@nixpkgs.nixlore.dev>
In-Reply-To: <402007@nixpkgs.nixlore.dev>
References: <402007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402007/commits/9684de69b0d37a28c03e5f626b26b114b96078a6
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was an edge case that #400458 missed, as there was no
reason to evaluate NixOS configurations during the review process.

This fixes the meta attribute inheritance in the wrapped version of
`xfce.thunar`, which would only be called by a NixOS module, and does
not appear in the main package set.

Reported-by: stormytuna <stormytuna@outlook.com>
Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/desktops/xfce/core/thunar/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/xfce/core/thunar/wrapper.nix b/pkgs/desktops/xfce/core/thunar/wrapper.nix
index 925f8487ee0b..e4b3cec39d84 100644
--- a/pkgs/desktops/xfce/core/thunar/wrapper.nix
+++ b/pkgs/desktops/xfce/core/thunar/wrapper.nix
@@ -42,7 +42,7 @@ symlinkJoin {
       homepage
       license
       platforms
-      maintainers
+      teams
       ;
 
     description =
