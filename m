From: "Hubert Jasudowicz" <hubert.jasudowicz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildah: Disable PIE hardening
Date: Tue, 07 Jan 2025 02:01:29 +0000
Message-ID: <371645.patch.4aa3295f84c4@nixpkgs.nixlore.dev>
In-Reply-To: <371645@nixpkgs.nixlore.dev>
References: <371645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371645/commits/4aa3295f84c43ed5acb4d6d3637823a7a96d8d48
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/buildah/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/buildah/default.nix b/pkgs/development/tools/buildah/default.nix
index 4b2ea26f6985..968825b79212 100644
--- a/pkgs/development/tools/buildah/default.nix
+++ b/pkgs/development/tools/buildah/default.nix
@@ -36,6 +36,9 @@ buildGoModule rec {
 
   doCheck = false;
 
+  # /nix/store/.../bin/ld: internal/mkcw/embed/entrypoint_amd64.o: relocation R_X86_64_32S against `.rodata.1' can not be used when making a PIE object; recompile with -fPIE
+  hardeningDisable = [ "pie" ];
+
   nativeBuildInputs = [
     go-md2man
     installShellFiles
