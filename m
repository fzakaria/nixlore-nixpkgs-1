From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] build-support: update `addBinToPathHook`, use `postHooks`
Date: Fri, 14 Feb 2025 09:52:36 +0000
Message-ID: <381997.patch.f4ee5dbf059e@nixpkgs.nixlore.dev>
In-Reply-To: <381997@nixpkgs.nixlore.dev>
References: <381997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381997/commits/f4ee5dbf059ee60d18a489fb8eeff26b7b57641d
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3a28ae97ed8ed545039c93f11ed80c9e75dca595)
---
 pkgs/build-support/setup-hooks/add-bin-to-path.sh | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/add-bin-to-path.sh b/pkgs/build-support/setup-hooks/add-bin-to-path.sh
index 375a544dc6a4..08cd43bf2902 100644
--- a/pkgs/build-support/setup-hooks/add-bin-to-path.sh
+++ b/pkgs/build-support/setup-hooks/add-bin-to-path.sh
@@ -9,5 +9,4 @@ addBinToPath () {
     export PATH
 }
 
-# shellcheck disable=SC2154
-addEnvHooks "$targetOffset" addBinToPath
+postHooks+=(addBinToPath)
