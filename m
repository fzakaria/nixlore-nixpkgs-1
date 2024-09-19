From: "jthulhu" <adrien.lc.mathieu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coq.autosubst: refactor
Date: Thu, 19 Sep 2024 08:57:38 +0000
Message-ID: <342990.patch.ab58a43064bd@nixpkgs.nixlore.dev>
In-Reply-To: <342990@nixpkgs.nixlore.dev>
References: <342990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342990/commits/ab58a43064bd4fe3d8647499c4073248e3d493ad
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather than explicitely naming each revision, since they all use the same naming scheme, we
encode that scheme directly using `releaseRev`.
---
 pkgs/development/coq-modules/autosubst/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/coq-modules/autosubst/default.nix b/pkgs/development/coq-modules/autosubst/default.nix
index 6f1f89ee6243..de4aec6c13ba 100644
--- a/pkgs/development/coq-modules/autosubst/default.nix
+++ b/pkgs/development/coq-modules/autosubst/default.nix
@@ -3,9 +3,9 @@
 mkCoqDerivation {
   pname = "autosubst";
 
-  release."1.7".rev    = "v1.7";
+  releaseRev = v: "v${v}";
+
   release."1.7".sha256 = "sha256-qoyteQ5W2Noxf12uACOVeHhPLvgmTzrvEo6Ts+FKTGI=";
-  release."1.8".rev    = "v1.8";
   release."1.8".sha256 = "sha256-n0lD8D+tjqkDDjFiE4CggxczOPS5TkEnxpB3zEwWZ2I=";
 
   inherit version;
