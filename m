From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] pam_rssh: drop DSA key support in tests due to OpenSSH v10
Date: Thu, 10 Apr 2025 09:14:01 +0000
Message-ID: <397626.patch.962af49f16bf@nixpkgs.nixlore.dev>
In-Reply-To: <397626@nixpkgs.nixlore.dev>
References: <397626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397626/commits/962af49f16bffcae383b8fef8dfd7505cb5d3225
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pam_rssh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/pam_rssh/package.nix b/pkgs/by-name/pa/pam_rssh/package.nix
index a3168a587419..cc95d3acc04a 100644
--- a/pkgs/by-name/pa/pam_rssh/package.nix
+++ b/pkgs/by-name/pa/pam_rssh/package.nix
@@ -40,9 +40,11 @@ rustPlatform.buildRustPackage rec {
   checkFlags = [
     # Fails because it tries finding authorized_keys in /home/$USER.
     "--skip=tests::parse_user_authorized_keys"
+    # Skip unsupported DSA keys since OpenSSH v10.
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
