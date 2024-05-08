From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy fails to build on platform riscv64
Date: Wed, 08 May 2024 17:43:23 +0000
Message-ID: <310067.c2101089221@nixpkgs.nixlore.dev>
In-Reply-To: <310067@nixpkgs.nixlore.dev>
References: <310067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310067#issuecomment-2101089221
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the ping @OPNA2608 :)

The fix for this is fairly trivial.
Either skip the shell completions/man pages[^1], or use something like
```diff
diff --git a/pkgs/servers/caddy/default.nix b/pkgs/servers/caddy/default.nix
index 399ce426d9dc..0045903d904b 100644
--- a/pkgs/servers/caddy/default.nix
+++ b/pkgs/servers/caddy/default.nix
@@ -5,6 +5,8 @@
 , caddy
 , testers
 , installShellFiles
+, buildPackages
+, stdenv
 }:
 let
   version = "2.7.6";
@@ -37,19 +39,19 @@ buildGoModule {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  postInstall = ''
+  postInstall = let caddy = if stdenv.buildPlatform.canExecute stdenv.hostPlatform then placeholder "out" else buildPackages.caddy; in ''
     install -Dm644 ${dist}/init/caddy.service ${dist}/init/caddy-api.service -t $out/lib/systemd/system
 
     substituteInPlace $out/lib/systemd/system/caddy.service --replace "/usr/bin/caddy" "$out/bin/caddy"
     substituteInPlace $out/lib/systemd/system/caddy-api.service --replace "/usr/bin/caddy" "$out/bin/caddy"
 
-    $out/bin/caddy manpage --directory manpages
+    ${caddy}/bin/caddy manpage --directory manpages
     installManPage manpages/*
 
     installShellCompletion --cmd caddy \
-      --bash <($out/bin/caddy completion bash) \
-      --fish <($out/bin/caddy completion fish) \
-      --zsh <($out/bin/caddy completion zsh)
+      --bash <(${caddy}/bin/caddy completion bash) \
+      --fish <(${caddy}/bin/caddy completion fish) \
+      --zsh <(${caddy}/bin/caddy completion zsh)
   '';
 
   passthru.tests = {
```
But I am upset that you (@onny) didn't even care enough to do the bare minimum and fill out the issue template.

[^1]: Technically only the `$out/bin/caddy manpage` kills the build, not the `installShellCompletion`, because bash pipefail defaults.
