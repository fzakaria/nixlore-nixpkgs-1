From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octoprint: fix build
Date: Sun, 17 Nov 2024 10:37:35 +0000
Message-ID: <356685.patch.ba667cec8f14@nixpkgs.nixlore.dev>
In-Reply-To: <356685@nixpkgs.nixlore.dev>
References: <356685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356685/commits/ba667cec8f14a307c30cf2be461605b18655e948
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix `werkzeug` override due to recent changes in
`werkzeug` derivation

analog to 1b9b0cf354a713a4a99dfcb21156316f448af64a on master

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/applications/misc/octoprint/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
index f695d0148cf2..0933600672ad 100644
--- a/pkgs/applications/misc/octoprint/default.nix
+++ b/pkgs/applications/misc/octoprint/default.nix
@@ -23,6 +23,7 @@ let
             werkzeug = super.werkzeug.overridePythonAttrs (oldAttrs: rec {
               version = "2.2.3";
               format = "setuptools";
+              pyproject = null;
               src = fetchPypi {
                 pname = "Werkzeug";
                 inherit version;
