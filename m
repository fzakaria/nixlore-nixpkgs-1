From: =?utf-8?q?M=C3=A9sz=C3=A1ros_Gergely?= <maetveis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnscontrol: install shell completions
Date: Wed, 05 Jun 2024 13:50:14 +0000
Message-ID: <317461.patch.accaf573b1ca@nixpkgs.nixlore.dev>
In-Reply-To: <317461@nixpkgs.nixlore.dev>
References: <317461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317461/commits/accaf573b1cae81af6deca4c3c1fc23e4a4cc052
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DNSControl has built-in shell completions as described
in [1]. They can be installed on disk and will be loaded by bash-completion
or zsh.

[1]: https://docs.dnscontrol.org/getting-started/getting-started#id-1.1.-shell-completion

(cherry picked from commit 9aeb7ee0696eebd7daa24d560b425e4598b5c2ed)
---
 pkgs/applications/networking/dnscontrol/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/dnscontrol/default.nix b/pkgs/applications/networking/dnscontrol/default.nix
index 58051120cc34..f69b869835e9 100644
--- a/pkgs/applications/networking/dnscontrol/default.nix
+++ b/pkgs/applications/networking/dnscontrol/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub, testers, dnscontrol }:
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles, testers, dnscontrol }:
 
 buildGoModule rec {
   pname = "dnscontrol";
@@ -13,10 +13,18 @@ buildGoModule rec {
 
   vendorHash = "sha256-kmnV1W0HGlxFZYYUeUd9D/zOabUhM5kDoTZTnRYJ2sM=";
 
+  nativeBuildInputs = [ installShellFiles ];
+
   subPackages = [ "." ];
 
   ldflags = [ "-s" "-w" "-X=main.version=${version}" ];
 
+  postInstall = ''
+    installShellCompletion --cmd dnscontrol \
+      --bash <($out/bin/dnscontrol shell-completion bash) \
+      --zsh <($out/bin/dnscontrol shell-completion zsh)
+  '';
+
   preCheck = ''
     # requires network
     rm pkg/spflib/flatten_test.go pkg/spflib/parse_test.go
