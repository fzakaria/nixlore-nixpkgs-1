From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetchgit: support adding extra passthru values
Date: Fri, 03 Jan 2025 00:25:09 +0000
Message-ID: <370432.patch.75c308b93351@nixpkgs.nixlore.dev>
In-Reply-To: <370432@nixpkgs.nixlore.dev>
References: <370432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370432/commits/75c308b9335188d482668e3952ebb9c6fcec7db1
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index fd267fe34de8..42e449059a6d 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -33,6 +33,7 @@ lib.makeOverridable (lib.fetchers.withNormalizedHash { } (
 , # Impure env vars (https://nixos.org/nix/manual/#sec-advanced-attributes)
   # needed for netrcPhase
   netrcImpureEnvVars ? []
+, passthru ? {}
 , meta ? {}
 , allowedRequisites ? null
 }:
@@ -121,6 +122,6 @@ stdenvNoCC.mkDerivation {
   passthru = {
     gitRepoUrl = url;
     inherit tag;
-  };
+  } // passthru;
 }
 ))
