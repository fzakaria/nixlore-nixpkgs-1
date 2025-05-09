From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/testing: improve wording of `vsockOffset` description
Date: Fri, 09 May 2025 08:19:29 +0000
Message-ID: <405508.patch.12c544e008ad@nixpkgs.nixlore.dev>
In-Reply-To: <405508@nixpkgs.nixlore.dev>
References: <405508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405508/commits/12c544e008ad9db38835c1eff99d94571738b5db
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jacek Galowicz <jacek@galowicz.de>
---
 nixos/lib/testing/nodes.nix                    | 7 ++++---
 nixos/modules/testing/test-instrumentation.nix | 7 ++++---
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index 258888fefa0a..2afafe52952e 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -88,9 +88,10 @@ in
         default = 2;
         type = types.ints.between 2 4294967296;
         description = ''
-          By default this assigns vsock numbers starting at 3 to the nodes.
-          On e.g. large builders used by multiple people, this would cause conflicts
-          between multiple users doing interactive debugging.
+          This field is only relevant when multiple users run the (interactive) 
+          driver outside the sandbox and with the SSH backdoor activated.
+          The typical symptom for this being a problem are error messages like this:
+          `vhost-vsock: unable to set guest cid: Address already in use`
 
           This option allows to assign an offset to each vsock number to
           resolve this.
diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
index 38784ab1c5fc..72098f76ddc5 100644
--- a/nixos/modules/testing/test-instrumentation.nix
+++ b/nixos/modules/testing/test-instrumentation.nix
@@ -93,9 +93,10 @@ in
         default = 2;
         type = types.ints.between 2 4294967296;
         description = ''
-          By default this assigns vsock numbers starting at 3 to the nodes.
-          On e.g. large builders used by multiple people, this would cause conflicts
-          between multiple users doing interactive debugging.
+          This field is only relevant when multiple users run the (interactive)
+          driver outside the sandbox and with the SSH backdoor activated.
+          The typical symptom for this being a problem are error messages like this:
+          `vhost-vsock: unable to set guest cid: Address already in use`
 
           This option allows to assign an offset to each vsock number to
           resolve this.
