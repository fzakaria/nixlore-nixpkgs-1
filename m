From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/23] emacs.pkgs.workgroups2: ignore compilation error
Date: Sat, 15 Mar 2025 15:01:29 +0000
Message-ID: <390155.patch.3a7aa9a721e7@nixpkgs.nixlore.dev>
In-Reply-To: <390155@nixpkgs.nixlore.dev>
References: <390155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390155/commits/3a7aa9a721e78a1826c19c4c63bec5e0d64125ac
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nix-community.org/build/4137393
---
 .../editors/emacs/elisp-packages/melpa-packages.nix             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 9ba3e30ec349..ad7b2db682ba 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1659,6 +1659,8 @@ let
 
         weibo = ignoreCompilationError super.weibo; # elisp error
 
+        workgroups2 = ignoreCompilationError super.workgroups2; # elisp error
+
         xenops = mkHome super.xenops;
 
         # missing optional dependencies
