From: "Matt Moriarity" <matt@mattmoriarity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.graphql-relay: relax poetry-core pin
Date: Sat, 11 Jan 2025 21:59:44 +0000
Message-ID: <373045.patch.bb0f32b7ef1a@nixpkgs.nixlore.dev>
In-Reply-To: <373045@nixpkgs.nixlore.dev>
References: <373045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373045/commits/bb0f32b7ef1a46b9153c4bf7746d63d4c22e42de
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/graphql-relay/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/graphql-relay/default.nix b/pkgs/development/python-modules/graphql-relay/default.nix
index a358ab4fe914..1d53dc62587d 100644
--- a/pkgs/development/python-modules/graphql-relay/default.nix
+++ b/pkgs/development/python-modules/graphql-relay/default.nix
@@ -35,6 +35,7 @@ buildPythonPackage rec {
   #
   postPatch = ''
     substituteInPlace pyproject.toml \
+      --replace-fail "poetry_core>=1,<2" "poetry-core" \
       --replace ', "setuptools>=59,<70"' ""
   '';
 
