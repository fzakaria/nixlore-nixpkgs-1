From: "Natsu Kagami" <nki@nkagami.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.plasma-workspace: Mark `plasma-sourceenv.sh` as non-exec
Date: Tue, 11 Jun 2024 04:47:06 +0000
Message-ID: <318978.patch.0dd87a6c73b6@nixpkgs.nixlore.dev>
In-Reply-To: <318978@nixpkgs.nixlore.dev>
References: <318978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318978/commits/0dd87a6c73b665f2aba0566f3d39aa6181c96230
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3c0320c3c09e009c18738ce3adfb16626da366bf)
---
 pkgs/kde/plasma/plasma-workspace/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/kde/plasma/plasma-workspace/default.nix b/pkgs/kde/plasma/plasma-workspace/default.nix
index 24e41b971cf0..42f46eef5eb0 100644
--- a/pkgs/kde/plasma/plasma-workspace/default.nix
+++ b/pkgs/kde/plasma/plasma-workspace/default.nix
@@ -31,6 +31,11 @@ mkKdeDerivation {
     })
   ];
 
+  postInstall = ''
+    # Prevent patching this shell file, it only is used by sourcing it from /bin/sh.
+    chmod -x $out/libexec/plasma-sourceenv.sh
+  '';
+
   extraNativeBuildInputs = [pkg-config spirv-tools];
   extraBuildInputs = [
     qtsvg
