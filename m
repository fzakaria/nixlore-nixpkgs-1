From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] emacs.pkgs.elpaDevelPackages.pq: move to common overrides
Date: Sat, 14 Sep 2024 20:12:17 +0000
Message-ID: <341912.patch.64fc1f51705e@nixpkgs.nixlore.dev>
In-Reply-To: <341912@nixpkgs.nixlore.dev>
References: <341912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341912/commits/64fc1f51705e72ad49d77efb2ee1ab63ca3866fa
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/elpa-common-overrides.nix    | 4 ++++
 .../editors/emacs/elisp-packages/elpa-devel-packages.nix      | 3 ---
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
index 0fc6d0bf4717..82694607b094 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
@@ -20,6 +20,10 @@ in
       '';
   });
 
+  pq = super.pq.overrideAttrs (old: {
+    buildInputs = old.buildInputs or [ ] ++ [ pkgs.postgresql ];
+  });
+
   # native compilation for tests/seq-tests.el never ends
   # delete tests/seq-tests.el to workaround this
   seq = super.seq.overrideAttrs (old: {
diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix
index 1d04c8f361e0..eb3476e08261 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix
@@ -50,9 +50,6 @@ self: let
     commonOverrides = import ./elpa-common-overrides.nix pkgs;
 
     overrides = self: super: {
-      pq = super.pq.overrideAttrs (old: {
-        buildInputs = (old.buildInputs or [ ]) ++ [ pkgs.postgresql ];
-      });
     };
 
     elpaDevelPackages =
