From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] omnom: fix firefox extension
Date: Tue, 01 Jul 2025 06:39:10 +0000
Message-ID: <421398.patch.db462ff67ebd@nixpkgs.nixlore.dev>
In-Reply-To: <421398@nixpkgs.nixlore.dev>
References: <421398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421398/commits/db462ff67ebd4457105357486d3f8a784adf08b0
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omnom/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/om/omnom/package.nix b/pkgs/by-name/om/omnom/package.nix
index 21e88dac825d..837c72984180 100644
--- a/pkgs/by-name/om/omnom/package.nix
+++ b/pkgs/by-name/om/omnom/package.nix
@@ -70,6 +70,7 @@ buildGoModule (finalAttrs: {
 
         pushd build
           zip "$out/omnom_ext_chrome.zip" ./* icons/* -x manifest_ff.json
+          cp manifest_ff.json manifest.json
           zip "$out/omnom_ext_firefox.zip" ./* icons/* -x manifest_ff.json
         popd
       '';
