From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocf-resource-agents: expose it's inputs as attributes
Date: Wed, 07 Feb 2024 19:31:44 +0000
Message-ID: <287051.patch.4ebe4721a622@nixpkgs.nixlore.dev>
In-Reply-To: <287051@nixpkgs.nixlore.dev>
References: <287051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287051/commits/4ebe4721a6220a6f6365787089e2149589b9de27
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With individual attributes exposed it's easier to interrogate and
upgrade constituents in `nixpkgs`.
---
 pkgs/os-specific/linux/ocf-resource-agents/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/ocf-resource-agents/default.nix b/pkgs/os-specific/linux/ocf-resource-agents/default.nix
index 36a536cf2063..e61e21514f22 100644
--- a/pkgs/os-specific/linux/ocf-resource-agents/default.nix
+++ b/pkgs/os-specific/linux/ocf-resource-agents/default.nix
@@ -65,6 +65,11 @@ runCommand "ocf-resource-agents" {
   #   $ nix edit -f. ocf-resource-agents
   # just work.
   pos = builtins.unsafeGetAttrPos "version" resource-agentsForOCF;
+
+  # Useful to build and undate inputs individually:
+  passthru.inputs = {
+    inherit resource-agentsForOCF drbdForOCF pacemakerForOCF;
+  };
 } ''
   mkdir -p $out/usr/lib/ocf
   ${lndir}/bin/lndir -silent "${resource-agentsForOCF}/lib/ocf/" $out/usr/lib/ocf
