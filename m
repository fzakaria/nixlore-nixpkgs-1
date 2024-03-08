From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetchgit: takes passthru argument
Date: Fri, 08 Mar 2024 18:10:29 +0000
Message-ID: <294329.patch.a985714a57c5@nixpkgs.nixlore.dev>
In-Reply-To: <294329@nixpkgs.nixlore.dev>
References: <294329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294329/commits/a985714a57c54cfa723c100b493311b18b2d0d88
X-GitHub-Login: ShamrockLee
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
