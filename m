From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] emacsPackages.ligo-mode: mark as broken on darwin
Date: Fri, 09 Aug 2024 12:14:55 +0000
Message-ID: <333433.patch.aea7d0b73a4c@nixpkgs.nixlore.dev>
In-Reply-To: <333433@nixpkgs.nixlore.dev>
References: <333433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333433/commits/aea7d0b73a4c0a2250f32d5892bbe1c477da9628
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Source hash on darwin is different from that on linux.
---
 .../emacs/elisp-packages/manual-packages/ligo-mode/package.nix  | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/package.nix
index 7b1a19fe3a3c..ed8dfd3cece8 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/package.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   lib,
   melpaBuild,
   fetchFromGitLab,
@@ -25,5 +26,6 @@ melpaBuild {
     homepage = "https://gitlab.com/ligolang/ligo";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ AndersonTorres ];
+    broken = stdenv.isDarwin; # different src hash on darwin
   };
 }
