From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs/installShellFiles: document how to not break cross-compilation
Date: Wed, 10 Jul 2024 03:43:29 +0000
Message-ID: <326016.patch.a2b9db8512eb@nixpkgs.nixlore.dev>
In-Reply-To: <326016@nixpkgs.nixlore.dev>
References: <326016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326016/commits/a2b9db8512eb46eb696da5c354be05afa8ba0e03
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/installShellFiles.section.md | 29 +++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/doc/hooks/installShellFiles.section.md b/doc/hooks/installShellFiles.section.md
index 834c6a37df15..2fe7054952d1 100644
--- a/doc/hooks/installShellFiles.section.md
+++ b/doc/hooks/installShellFiles.section.md
@@ -17,7 +17,18 @@ The `installShellCompletion` function takes one or more paths to shell completio
     installShellCompletion --zsh --name _foobar share/completions.zsh
     # implicit behavior
     installShellCompletion share/completions/foobar.{bash,fish,zsh}
-    # using named fd
+  '';
+}
+```
+
+When generating completions requires the execution of programs,
+it's necessary to disable this process during cross-compilation.
+This is because the current build platform may not be able to run binaries of the host platform.
+
+```nix
+{
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    # Utilizing named file descriptor
     installShellCompletion --cmd foobar \
       --bash <($out/bin/foobar --bash-completion) \
       --fish <($out/bin/foobar --fish-completion) \
@@ -25,3 +36,19 @@ The `installShellCompletion` function takes one or more paths to shell completio
   '';
 }
 ```
+
+An alternative to disabling this postInstall step, is to use the emulator package if available:
+The emulator expects a binary executable as an argument,
+so you may have to prefix the script interpreter executable or
+run the unwrapped version of the program in case the program is wrapped with a shell wrapper.
+
+```
+{
+  preFixup = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
+    installShellCompletion --cmd rg \
+      --bash <(${stdenv.hostPlatform.emulator buildPackages} $out/bin/rg --generate complete-bash) \
+      --fish <(${stdenv.hostPlatform.emulator buildPackages} $out/bin/rg --generate complete-fish) \
+      --zsh <(${stdenv.hostPlatform.emulator buildPackages} $out/bin/rg --generate complete-zsh)
+  '';
+}
+```
