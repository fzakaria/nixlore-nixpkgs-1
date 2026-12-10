From: "Albert Bogusz" <albert@bogusz.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] dotnet: Generate native shell completions for SDK 10+
Date: Thu, 10 Dec 2026 13:21:27 +0000
Message-ID: <600349.patch.9efa04f7a362@nixpkgs.nixlore.dev>
In-Reply-To: <600349@nixpkgs.nixlore.dev>
References: <600349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600349/commits/9efa04f7a3625dc68d03da3ad13f32e2ea315342
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/wrapper.nix | 39 +++++++++++++++----
 1 file changed, 32 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/wrapper.nix b/pkgs/development/compilers/dotnet/wrapper.nix
index 718f44dd1a7b..7a0e5ddeb7fb 100644
--- a/pkgs/development/compilers/dotnet/wrapper.nix
+++ b/pkgs/development/compilers/dotnet/wrapper.nix
@@ -65,13 +65,38 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  postInstall = ''
-    # completions snippets taken from https://learn.microsoft.com/en-us/dotnet/core/tools/enable-tab-autocomplete
-    installShellCompletion --cmd dotnet \
-      --bash ${./completions/dotnet.bash} \
-      --zsh ${./completions/dotnet.zsh} \
-      --fish ${./completions/dotnet.fish}
-  '';
+  # completions are SDK-only
+  postInstall = lib.optionalString (type == "sdk") (
+    # `dotnet completions script <shell>` was added in .NET 10
+    if
+      lib.versionAtLeast unwrapped.version "10"
+      && stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform
+    then
+      let
+        completions = "$out/bin/dotnet completions script";
+        # Nushell output was only fixed in .NET 11: https://github.com/dotnet/sdk/pull/54743
+        withNu = lib.versionAtLeast unwrapped.version "11";
+      in
+      ''
+        (
+          source ${./dotnet-setup-hook.sh}
+          installShellCompletion --cmd dotnet \
+            --powershell <(${completions} pwsh) \
+            --bash <(${completions} bash) \
+            --zsh <(${completions} zsh) \
+            --fish <(${completions} fish) \
+            ${lib.optionalString withNu "--nushell <(${completions} nushell)"}
+        )
+      ''
+    else
+      ''
+        # completions snippets taken from https://learn.microsoft.com/en-us/dotnet/core/tools/enable-tab-autocomplete#dynamic-completion-scripts-all-versions
+        installShellCompletion --cmd dotnet \
+          --bash ${./completions/dotnet.bash} \
+          --zsh ${./completions/dotnet.zsh} \
+          --fish ${./completions/dotnet.fish}
+      ''
+  );
 
   doInstallCheck = true;
 
