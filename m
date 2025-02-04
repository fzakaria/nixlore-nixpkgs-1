From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: use 'emulator' in shell completion example
Date: Tue, 04 Feb 2025 12:39:06 +0000
Message-ID: <379334.patch.7807283e0064@nixpkgs.nixlore.dev>
In-Reply-To: <379334@nixpkgs.nixlore.dev>
References: <379334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379334/commits/7807283e0064dc044f0e58c932b9fc5d9b22cdaa
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #379330.
---
 doc/hooks/installShellFiles.section.md | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/doc/hooks/installShellFiles.section.md b/doc/hooks/installShellFiles.section.md
index edaea5895a3b..ad1498699b65 100644
--- a/doc/hooks/installShellFiles.section.md
+++ b/doc/hooks/installShellFiles.section.md
@@ -99,12 +99,14 @@ failure. To prevent this, guard the completion generation commands.
 ```nix
 {
   nativeBuildInputs = [ installShellFiles ];
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    # using named fd
-    installShellCompletion --cmd foobar \
-      --bash <($out/bin/foobar --bash-completion) \
-      --fish <($out/bin/foobar --fish-completion) \
-      --zsh <($out/bin/foobar --zsh-completion)
-  '';
+  postInstall =
+    let
+      emulator = stdenv.hostPlatform.emulator buildPackages;
+    in ''
+      installShellCompletion --cmd foobar \
+        --bash <(${emulator} "$out/bin/foobar" --bash-completion) \
+        --fish <(${emulator} "$out/bin/foobar" --fish-completion) \
+        --zsh <(${emulator} "$out/bin/foobar" --zsh-completion)
+    '';
 }
 ```
