From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devbox: 0.13.0 -> 0.13.3
Date: Fri, 04 Oct 2024 20:32:36 +0000
Message-ID: <346260.c2394525374@nixpkgs.nixlore.dev>
In-Reply-To: <346260@nixpkgs.nixlore.dev>
References: <346260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346260#issuecomment-2394525374
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please fix cross compilation:
```diff
diff --git i/pkgs/development/tools/devbox/default.nix w/pkgs/development/tools/devbox/default.nix
index b0432c609a8c..cc2e9a61e04a 100644
--- i/pkgs/development/tools/devbox/default.nix
+++ w/pkgs/development/tools/devbox/default.nix
@@ -2,6 +2,7 @@
 , fetchFromGitHub
 , installShellFiles
 , lib
+, stdenv
 }:
 buildGoModule rec {
   pname = "devbox";
@@ -27,7 +28,7 @@ buildGoModule rec {

   nativeBuildInputs = [ installShellFiles ];

-  postInstall = ''
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd devbox \
       --bash <($out/bin/devbox completion bash) \
       --fish <($out/bin/devbox completion fish) \

```
