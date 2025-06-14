From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinxHook: move to preFixupPhases
Date: Sat, 14 Jun 2025 19:23:41 +0000
Message-ID: <416771.patch.facae77bf5d3@nixpkgs.nixlore.dev>
In-Reply-To: <416771@nixpkgs.nixlore.dev>
References: <416771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416771/commits/facae77bf5d377b44069a821c667312b12a926ae
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If sphinxHook runs before the fixup phase, possibly generated manpages
will get compressed in the fixup phase.
---
 pkgs/development/interpreters/python/hooks/sphinx-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/hooks/sphinx-hook.sh b/pkgs/development/interpreters/python/hooks/sphinx-hook.sh
index 6825b5f4db04..b077438323dd 100644
--- a/pkgs/development/interpreters/python/hooks/sphinx-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/sphinx-hook.sh
@@ -69,4 +69,4 @@ installSphinxPhase() {
     runHook postInstallSphinx
 }
 
-appendToVar preDistPhases buildSphinxPhase installSphinxPhase
+appendToVar preFixupPhases buildSphinxPhase installSphinxPhase
