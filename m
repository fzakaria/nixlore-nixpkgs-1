From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] emacsPackages.xeft: remove redundant NIX_CFLAGS_COMPILE
Date: Sat, 14 Sep 2024 20:12:22 +0000
Message-ID: <341912.patch.043efd2f1952@nixpkgs.nixlore.dev>
In-Reply-To: <341912@nixpkgs.nixlore.dev>
References: <341912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341912/commits/043efd2f19525fae68fea60a3eff380011103cf0
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NIX_CFLAGS_COMPILE will be added by the CXX wrapper.
---
 .../editors/emacs/elisp-packages/elpa-common-overrides.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
index a181f85ed61c..1b33f0455316 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
@@ -140,7 +140,7 @@ in
     buildPhase =
       old.buildPhase or ""
       + ''
-        $CXX -shared -o xapian-lite${libExt} xapian-lite.cc $NIX_CFLAGS_COMPILE -lxapian
+        $CXX -shared -o xapian-lite${libExt} xapian-lite.cc -lxapian
       '';
     postInstall =
       old.postInstall or ""
