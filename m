From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] emacs: format genericBuild in preparation for adding more flags
Date: Sat, 20 Jul 2024 02:13:59 +0000
Message-ID: <328573.patch.2bc61ad2ba34@nixpkgs.nixlore.dev>
In-Reply-To: <328573@nixpkgs.nixlore.dev>
References: <328573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328573/commits/2bc61ad2ba34c003db66e7716849066449a87ab7
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/build-support/generic.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/build-support/generic.nix b/pkgs/applications/editors/emacs/build-support/generic.nix
index bdf1cd4e50f3..e455e4cf824b 100644
--- a/pkgs/applications/editors/emacs/build-support/generic.nix
+++ b/pkgs/applications/editors/emacs/build-support/generic.nix
@@ -83,7 +83,11 @@ stdenv.mkDerivation (finalAttrs: ({
 
     find $out/share/emacs -type f -name '*.el' -print0 \
       | xargs -0 -I {} -n 1 -P $NIX_BUILD_CORES sh -c \
-          "emacs --batch --eval '(setq large-file-warning-threshold nil)' -f batch-native-compile {} || true"
+          "emacs \
+             --batch \
+             --eval '(setq large-file-warning-threshold nil)' \
+             -f batch-native-compile {} \
+           || true"
   '';
 }
 
