From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! check-meta: warn about misinterpreted *Array variables
Date: Fri, 16 Aug 2024 12:42:35 +0000
Message-ID: <335110.patch.e4d9ff2d1163@nixpkgs.nixlore.dev>
In-Reply-To: <335110@nixpkgs.nixlore.dev>
References: <335110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335110/commits/e4d9ff2d1163d5d5685ee3b8b36e8324ced313cc
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index bba33fe0aabe..e9916b9b4899 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -452,11 +452,15 @@ let
       { valid = "warn"; reason = "maintainerless"; errormsg = "has no maintainers"; }
     else if unstructuredArrays attrs != [] then
       let
-        variables = builtins.concatStringsSep ", " (unstructuredArrays attrs);
+        quote = s: ''"${s}"'';
+        variables = unstructuredArrays attrs;
+        variablesStr = builtins.concatStringsSep ", " (map quote variables);
+        usePlural = variables != [(builtins.head variables)];
+        plural = optionalString usePlural "s";
       in
       { valid = "warn";
         reason = "unstructured-arrays";
-        errormsg = "The following variables will be misinterpreted as single element bash arrays because __structuredAttrs is not set: ${variables}";
+        errormsg = "The variable${plural} ${variablesStr} will be misinterpreted as single element bash array${plural} because __structuredAttrs is not set";
       }
     # -----
     else validYes;
