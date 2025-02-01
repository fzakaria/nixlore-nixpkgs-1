From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-agent: 0.43.3 -> 0.44.2
Date: Sat, 01 Feb 2025 18:56:12 +0000
Message-ID: <378605.patch.583f4822cdc9@nixpkgs.nixlore.dev>
In-Reply-To: <378605@nixpkgs.nixlore.dev>
References: <378605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378605/commits/583f4822cdc984c64f14184268b0440ad498565c
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.44.0 and 0.44.1 have tags but aren't "proper" releases due to some CI
and human errors.

0.44.2 is the first "official" release after 0.43.3.

https://github.com/grafana/agent/releases/tag/v0.44.2

diff: https://github.com/grafana/agent/compare/v0.43.4...v0.44.2
---
 pkgs/by-name/gr/grafana-agent/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-agent/package.nix b/pkgs/by-name/gr/grafana-agent/package.nix
index c88b2481b7fd..1f078052a55a 100644
--- a/pkgs/by-name/gr/grafana-agent/package.nix
+++ b/pkgs/by-name/gr/grafana-agent/package.nix
@@ -17,28 +17,28 @@
 # FIXME: unpin when fixed upstream
 buildGo122Module rec {
   pname = "grafana-agent";
-  version = "0.43.4";
+  version = "0.44.2";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "agent";
-    rev = "v${version}";
-    hash = "sha256-VmGxe2bwp7It1Po+6kLia952PcT2MIg60qp3V/uRvUM=";
+    tag = "v${version}";
+    hash = "sha256-dAfiTJ0DlChriYOl/bPCEHj/UpbZ2a8BZBCQ82H+O9I=";
   };
 
-  vendorHash = "sha256-aFGxRw0l56tO3NxpzAKKj8fl4Uj4tSVWqCK3YcZjjMc=";
+  vendorHash = "sha256-6nXUeRpaezzfRykqMCtwP0FQZchRdxLmtupVAMNAjmY=";
   proxyVendor = true; # darwin/linux hash mismatch
 
   frontendYarnOfflineCache = fetchYarnDeps {
     yarnLock = src + "/internal/web/ui/yarn.lock";
-    hash = "sha256-kThqcjQ7qdSSs6bItSfLSW1WXpEYEA9BSLmyRfeCLyw=";
+    hash = "sha256-uqKOGSEnR9CU4vlahldrLxDb3z7Yt1DebyRB91NQMRc=";
   };
 
   ldflags = let
     prefix = "github.com/grafana/agent/internal/build";
   in [
     "-s" "-w"
-    # https://github.com/grafana/agent/blob/v0.41.0/Makefile#L132-L137
+    # https://github.com/grafana/agent/blob/v0.44.2/Makefile#L132-L137
     "-X ${prefix}.Version=${version}"
     "-X ${prefix}.Branch=v${version}"
     "-X ${prefix}.Revision=v${version}"
