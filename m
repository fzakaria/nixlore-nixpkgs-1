From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openssh: 9.9p2 -> 10.0p2
Date: Mon, 14 Apr 2025 09:11:54 +0000
Message-ID: <397626.rc2041735370@nixpkgs.nixlore.dev>
In-Reply-To: <397626.patch.0f5bfe46dcfe@nixpkgs.nixlore.dev>
References: <397626@nixpkgs.nixlore.dev> <397626.patch.0f5bfe46dcfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397626#discussion_r2041735370
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -36,6 +36,8 @@
>    withSecurityKey ? !stdenv.hostPlatform.isStatic,
>    withFIDO ? stdenv.hostPlatform.isUnix && !stdenv.hostPlatform.isMusl && withSecurityKey,
>    withPAM ? stdenv.hostPlatform.isLinux,
> +  # Attempts to mlock the entire sshd process on startup to prevent swapping.
> +  withMlock ? stdenv.hostPlatform.isLinux,
>    dsaKeysSupport ? false,

This can be removed as it can not be used anymore.

`pam_rssh` is the last remaining user in nixpkgs, it will likely need some adjustment

```diff
diff --git a/pkgs/by-name/pa/pam_rssh/package.nix b/pkgs/by-name/pa/pam_rssh/package.nix
index a3168a587419..cbdea0480a65 100644
--- a/pkgs/by-name/pa/pam_rssh/package.nix
+++ b/pkgs/by-name/pa/pam_rssh/package.nix
@@ -40,9 +40,11 @@ rustPlatform.buildRustPackage rec {
   checkFlags = [
     # Fails because it tries finding authorized_keys in /home/$USER.
     "--skip=tests::parse_user_authorized_keys"
+    # Skip unsupported DSA keys
+    "--skip=sign_verify::test_dsa_sign_verify"
   ];
 
-  nativeCheckInputs = [ (openssh.override { dsaKeysSupport = true; }) ];
+  nativeCheckInputs = [ openssh ];
 
   env.USER = "nixbld";
 
@@ -55,7 +57,6 @@ rustPlatform.buildRustPackage rec {
     ssh-keygen -q -N "" -t ecdsa -b 256 -f $HOME/.ssh/id_ecdsa256
     ssh-keygen -q -N "" -t ed25519 -f $HOME/.ssh/id_ed25519
     ssh-keygen -q -N "" -t rsa -f $HOME/.ssh/id_rsa
-    ssh-keygen -q -N "" -t dsa -f $HOME/.ssh/id_dsa
     export SSH_AUTH_SOCK=$HOME/ssh-agent.sock
     eval $(ssh-agent -a $SSH_AUTH_SOCK)
     ssh-add $HOME/.ssh/id_ecdsa521
@@ -63,7 +64,6 @@ rustPlatform.buildRustPackage rec {
     ssh-add $HOME/.ssh/id_ecdsa256
     ssh-add $HOME/.ssh/id_ed25519
     ssh-add $HOME/.ssh/id_rsa
-    ssh-add $HOME/.ssh/id_dsa
   '';
 
   meta = with lib; {
```
