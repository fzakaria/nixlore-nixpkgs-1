From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] fixup! various: Improve meta.position accuracy
Date: Fri, 27 Nov 2026 11:48:02 +0000
Message-ID: <594068.patch.01342080ccd6@nixpkgs.nixlore.dev>
In-Reply-To: <594068@nixpkgs.nixlore.dev>
References: <594068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594068/commits/01342080ccd66c1e8f841f70ca9295f929ab323e
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5937e1a3d636..daccc319f2b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4547,7 +4547,7 @@ with pkgs;
           };
         }).overrideAttrs
           (old: {
-            meta.maintainers = ccache.meta.maintainers;
+            meta = old.meta or {} // ccache.meta;
           })
       )
       {
