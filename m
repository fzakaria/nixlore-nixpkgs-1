From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwanted boilerplate: finalAttrs.finalPackage.doCheck
Date: Tue, 12 Dec 2023 17:46:36 +0000
Message-ID: <272978.c1852525846@nixpkgs.nixlore.dev>
In-Reply-To: <272978@nixpkgs.nixlore.dev>
References: <272978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272978#issuecomment-1852525846
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<s>I believe this could be fixed by putting the cross logic into the default value of the `doCheck` argument directly. Something like
```diff
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index faa83507893f..2ae5dde79fd1 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -158,7 +158,7 @@ let
 
 # TODO(@Ericson2314): Make unconditional / resolve #33599
 # Check phase
-, doCheck ? config.doCheckByDefault or false
+, doCheck ? (config.doCheckByDefault or false) && stdenv.buildPlatform.canExecute stdenv.hostPlatform
 
 # TODO(@Ericson2314): Make unconditional / resolve #33599
 # InstallCheck phase
```
</s>

Edit: Never mind, this doesn't work
