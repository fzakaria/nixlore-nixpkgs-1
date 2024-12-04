From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudquery: init at 6.11.2
Date: Wed, 04 Dec 2024 07:22:16 +0000
Message-ID: <357718.rc1868840073@nixpkgs.nixlore.dev>
In-Reply-To: <357718.rc1867543624@nixpkgs.nixlore.dev>
References: <357718@nixpkgs.nixlore.dev> <357718.rc1867543624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357718#discussion_r1868840073
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudquery/package.nix b/pkgs/by-name/cl/cloudquery/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    "-w"
> +    "-X github.com/cloudquery/cloudquery/cli/cmd.Version=${version}"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/cli $out/bin/cloudquery
> +    rm $out/bin/gen
> +  '';

> I get build errors with the code above.

Probably you didn't put `stdenv` at the top or didn't put `installShellFiles` into `nativeBuildInputs`. Here's the documentation for installing shell completions: https://github.com/NixOS/nixpkgs/blob/d18ef8212246b78339007d745738aa4ce5d34230/doc/hooks/installShellFiles.section.md#installshellcompletion-installshellfiles-installshellcompletion

Also we can use `stdenvNoCC` instead of `stdenv` here.

Full diff (click here to expand)
```diff
diff --git a/pkgs/by-name/cl/cloudquery/package.nix b/pkgs/by-name/cl/cloudquery/package.nix
index 3b245cf82414..d1ff8af97edf 100644
--- a/pkgs/by-name/cl/cloudquery/package.nix
+++ b/pkgs/by-name/cl/cloudquery/package.nix
@@ -2,6 +2,8 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  installShellFiles,
+  stdenvNoCC,
 }:
 
 buildGoModule rec {
@@ -21,6 +23,10 @@ buildGoModule rec {
 
   modRoot = "cli";
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
   # Some checks fail to download deps
   doCheck = false;
 
@@ -30,10 +36,17 @@ buildGoModule rec {
     "-X github.com/cloudquery/cloudquery/cli/cmd.Version=${version}"
   ];
 
-  postInstall = ''
-    mv $out/bin/cli $out/bin/cloudquery
-    rm $out/bin/gen
-  '';
+  postInstall =
+    ''
+      mv $out/bin/cli $out/bin/cloudquery
+      rm $out/bin/gen
+    ''
+    + lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
+      installShellCompletion --cmd cloudquery \
+        --bash <($out/bin/cloudquery completion bash) \
+        --fish <($out/bin/cloudquery completion fish) \
+        --zsh <($out/bin/cloudquery completion zsh)
+    '';
 
   meta = {
     description = "Data movement tool to sync data from any source to any destination";
```
> Why do we need this? I built the original app from source and also downloaded the pre-built binary and neither include shell completion.

Of course the package works without shell completions, it's just an extra nice to have thing that is more convenient on NixOS. If you want to have shell completions on other distros, you may need to put a line in your .bashrc/.zshrc or whatever shell you're using for every single program.

(sorry for kind of the duplicate information, GitHub doesn't load previous comments automatically without a full page reload and I didn't see yours)
