From: "Tau" <git@alice-carroll.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srcOnly: make the `-source` suffix optional
Date: Sun, 11 Aug 2024 13:09:22 +0000
Message-ID: <333900.patch.82de033b39f1@nixpkgs.nixlore.dev>
In-Reply-To: <333900@nixpkgs.nixlore.dev>
References: <333900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333900/commits/82de033b39f10d2736ade29c27ba2b76eec2e298
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/src-only/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/src-only/default.nix b/pkgs/build-support/src-only/default.nix
index bb91c6b4bba9..b2e5c0e7b3ac 100644
--- a/pkgs/build-support/src-only/default.nix
+++ b/pkgs/build-support/src-only/default.nix
@@ -35,12 +35,19 @@
   A derivation that runs a derivation's `unpackPhase` and `patchPhase`, and then copies the result to the output path.
 */
 
-attrs:
+{
+  sourceSuffix ? true,
+  ...
+}@attrs:
 let
   argsToOverride =
     args:
     {
-      name = "${args.name or "${args.pname}-${args.version}"}-source";
+      name =
+        let
+          name = args.name or "${args.pname}-${args.version}";
+        in
+        if sourceSuffix then "${name}-source" else name;
 
       outputs = [ "out" ];
 
