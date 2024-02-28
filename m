From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] nixops_unstable_*: Internal rename
Date: Wed, 28 Feb 2024 14:27:19 +0000
Message-ID: <292099.patch.bc2a13998c75@nixpkgs.nixlore.dev>
In-Reply-To: <292099@nixpkgs.nixlore.dev>
References: <292099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292099/commits/bc2a13998c7576ae1ccb00ad98f765b6f828e50c
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/nixops/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/nixops/default.nix b/pkgs/applications/networking/cluster/nixops/default.nix
index abaa62a8bfdb..92a38618e662 100644
--- a/pkgs/applications/networking/cluster/nixops/default.nix
+++ b/pkgs/applications/networking/cluster/nixops/default.nix
@@ -30,9 +30,9 @@ let
   # selector is a function mapping pythonPackages to a list of plugins
   # e.g. nixops_unstable.withPlugins (ps: with ps; [ nixops-aws ])
   withPlugins' = { availablePlugins }: selector: let
-   selected = selector availablePlugins;
+   selectedPlugins = selector availablePlugins;
    r = python.pkgs.toPythonApplication (python.pkgs.nixops.overridePythonAttrs (old: {
-    propagatedBuildInputs = old.propagatedBuildInputs ++ selected;
+    propagatedBuildInputs = old.propagatedBuildInputs ++ selectedPlugins;
 
     # Propagating dependencies leaks them through $PYTHONPATH which causes issues
     # when used in nix-shell.
