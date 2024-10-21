From: "Julian Schmidhuber" <git@schmidhuberj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dool: fix plugins not usable
Date: Mon, 21 Oct 2024 15:31:30 +0000
Message-ID: <350267.patch.13b728f3b55a@nixpkgs.nixlore.dev>
In-Reply-To: <350267@nixpkgs.nixlore.dev>
References: <350267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350267/commits/13b728f3b55a2c572e219d90a0fad07fa4d161cc
X-GitHub-Login: Schmiddiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to a change of dool regarding packaging plugins in
https://github.com/scottchiefbaker/dool/pull/74, the previous
substitution did not work anymore. This PR loads plugins by default
again.
---
 pkgs/tools/system/dool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/dool/default.nix b/pkgs/tools/system/dool/default.nix
index 4a958d621606..b7ff128131e8 100644
--- a/pkgs/tools/system/dool/default.nix
+++ b/pkgs/tools/system/dool/default.nix
@@ -26,8 +26,8 @@ stdenv.mkDerivation rec {
   # fix the plugins directory
   postPatch = ''
     substituteInPlace dool \
-      --replace \
-        "os.path.abspath(os.path.dirname(sys.argv[0])) + '/plugins/'" \
+      --replace-fail \
+        "os.path.dirname(os.path.abspath(__file__)) + '/plugins/'" \
         "'$out/share/dool/'"
   '';
 
