From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octoprint: fix build
Date: Fri, 18 Oct 2024 15:15:23 +0000
Message-ID: <349553.patch.1b9b0cf354a7@nixpkgs.nixlore.dev>
In-Reply-To: <349553@nixpkgs.nixlore.dev>
References: <349553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349553/commits/1b9b0cf354a713a4a99dfcb21156316f448af64a
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix `werkzeug` override due to recent changes in
`werkzeug` derivation

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/applications/misc/octoprint/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
index a241a109091e..33a319f5537f 100644
--- a/pkgs/applications/misc/octoprint/default.nix
+++ b/pkgs/applications/misc/octoprint/default.nix
@@ -23,6 +23,7 @@ let
           werkzeug = super.werkzeug.overridePythonAttrs (oldAttrs: rec {
             version = "2.2.3";
             format = "setuptools";
+            pyproject = null;
             src = fetchPypi {
               pname = "Werkzeug";
               inherit version;
