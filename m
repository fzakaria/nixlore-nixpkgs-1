From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.copilot: move nodejs to propagatedUserEnvPkgs
Date: Wed, 17 Jul 2024 15:48:15 +0000
Message-ID: <327952.patch.f5380ca553a9@nixpkgs.nixlore.dev>
In-Reply-To: <327952@nixpkgs.nixlore.dev>
References: <327952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327952/commits/f5380ca553a9f988fe47b99e28ed6b9975a375fa
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nodejs is only needed at runtime, it is not needed at build time.
---
 .../emacs/elisp-packages/manual-packages/copilot/default.nix   | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/default.nix
index d7425da2cd67..e5334e9563d2 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/default.nix
@@ -23,10 +23,11 @@ melpaBuild {
   packageRequires = [
     dash
     editorconfig
-    nodejs
     s
   ];
 
+  propagatedUserEnvPkgs = [ nodejs ];
+
   meta = {
     description = "Unofficial copilot plugin for Emacs";
     homepage = "https://github.com/zerolfx/copilot.el";
