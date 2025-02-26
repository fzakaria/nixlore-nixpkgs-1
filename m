From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release-small: fix nesting on new acme tests
Date: Wed, 26 Feb 2025 07:50:48 +0000
Message-ID: <385192.patch.a8ff6cf2e076@nixpkgs.nixlore.dev>
In-Reply-To: <385192@nixpkgs.nixlore.dev>
References: <385192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385192/commits/a8ff6cf2e076f49a01f8568b83f332a29c1b782a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-small.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index e29070219ef0..ec0490427139 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -48,10 +48,12 @@ rec {
       dummy
       ;
     tests = {
-      inherit (nixos'.tests.acme)
-        http01-builtin
-        dns01
-        ;
+      acme = {
+        inherit (nixos'.tests.acme)
+          http01-builtin
+          dns01
+          ;
+      };
       inherit (nixos'.tests)
         containers-imperative
         containers-ip
