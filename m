From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] k9s: ship skins
Date: Sat, 12 Jul 2025 15:14:06 +0000
Message-ID: <424624.patch.78b33f638b92@nixpkgs.nixlore.dev>
In-Reply-To: <424624@nixpkgs.nixlore.dev>
References: <424624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424624/commits/78b33f638b92fd77acb32c5001ac3b4e92e21fd7
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These allow users to easily configure skins available upstream, for example by linking them to their home config dir.

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/k9/k9s/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/k9/k9s/package.nix b/pkgs/by-name/k9/k9s/package.nix
index 72c9378d35c4..f25b2d4eb652 100644
--- a/pkgs/by-name/k9/k9s/package.nix
+++ b/pkgs/by-name/k9/k9s/package.nix
@@ -59,6 +59,9 @@ buildGoModule (finalAttrs: {
       --bash <($out/bin/k9s completion bash) \
       --fish <($out/bin/k9s completion fish) \
       --zsh <($out/bin/k9s completion zsh)
+
+    mkdir -p $out/share/k9s/skins
+    cp -r $src/skins/* $out/share/k9s/skins/
   '';
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
