From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doppler: fix postInstall hook
Date: Fri, 19 Jul 2024 12:28:30 +0000
Message-ID: <328425.patch.1173670bc61b@nixpkgs.nixlore.dev>
In-Reply-To: <328425@nixpkgs.nixlore.dev>
References: <328425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328425/commits/1173670bc61b1e3329d7e00d46726ba85210b9ef
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doppler/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/do/doppler/package.nix b/pkgs/by-name/do/doppler/package.nix
index 29537bcb9abb..47e7e0fbfbc7 100644
--- a/pkgs/by-name/do/doppler/package.nix
+++ b/pkgs/by-name/do/doppler/package.nix
@@ -27,7 +27,11 @@ buildGoModule rec {
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = ''
+    # Fixes Unable to create config directory /homeless-shelter/.doppler
+    export HOME=$PWD
+
     mv $out/bin/cli $out/bin/doppler
+
     installShellCompletion --cmd doppler \
       --bash <($out/bin/doppler completion bash) \
       --fish <($out/bin/doppler completion fish) \
