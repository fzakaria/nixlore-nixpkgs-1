From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ssh-tpm-agent: add nix-update-script
Date: Sat, 19 Oct 2024 03:33:38 +0000
Message-ID: <349684.patch.08ce5e6f7b35@nixpkgs.nixlore.dev>
In-Reply-To: <349684@nixpkgs.nixlore.dev>
References: <349684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349684/commits/08ce5e6f7b3546f477bc51755db50da239650256
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssh-tpm-agent/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ss/ssh-tpm-agent/package.nix b/pkgs/by-name/ss/ssh-tpm-agent/package.nix
index 416429cb2643..eee6dbe872c9 100644
--- a/pkgs/by-name/ss/ssh-tpm-agent/package.nix
+++ b/pkgs/by-name/ss/ssh-tpm-agent/package.nix
@@ -1,6 +1,7 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
+, nix-update-script
 , openssl
 }:
 
@@ -23,6 +24,8 @@ buildGoModule rec {
     openssl
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "SSH agent with support for TPM sealed keys for public key authentication";
     homepage = "https://github.com/Foxboron/ssh-tpm-agent";
