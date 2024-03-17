From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] lib.customisation.hydraJob: system is optional
Date: Sun, 17 Mar 2024 21:58:32 +0000
Message-ID: <296769.patch.7f61ae866b9e@nixpkgs.nixlore.dev>
In-Reply-To: <296769@nixpkgs.nixlore.dev>
References: <296769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296769/commits/7f61ae866b9e287ceb155a3acc4e42200bf17612
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The real _derivation system_ is best retrieved from `drvPath`.
Putting this in an attribute with this simple name is ambiguous,
because it can refer to either the `hostPlatform.system` or
`buildPlatform.system`, which are unequal in cross compilation.
The _system_ attribute tends to refer to the _derivation system_
which is the `buildPlatform.system`, but this is an implementation
detail of the package internals, and it is not relevant to any
in-language consumers of the package, especially considering that
knowledge about one `system` does not imply anything about the many
possible `system`s that can be in the derivation's build closure,
which tends to be equally relevant for the process of realisation.
---
 lib/customisation.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index d1d987d3dcf9..9600f1f9d00b 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -465,9 +465,12 @@ rec {
 
       commonAttrs =
         {
-          inherit (drv) name system meta;
+          inherit (drv) name meta;
           inherit outputs;
         }
+        // optionalAttrs (drv ? system) {
+          inherit (drv) system;
+        }
         // optionalAttrs (drv._hydraAggregate or false) {
           _hydraAggregate = true;
           constituents = map hydraJob (flatten drv.constituents);
