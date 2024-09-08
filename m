From: "Florian Sanders" <florian.sanders@clever-cloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clever-tools: remove update notifications
Date: Sun, 08 Sep 2024 13:31:42 +0000
Message-ID: <340516.patch.b6667a4e3ef5@nixpkgs.nixlore.dev>
In-Reply-To: <340516@nixpkgs.nixlore.dev>
References: <340516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340516/commits/b6667a4e3ef56bd108261644154b16dd75adafcb
X-GitHub-Login: florian-sanders-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clever-tools/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cl/clever-tools/package.nix b/pkgs/by-name/cl/clever-tools/package.nix
index d55bf8a8bd22..01832874d51f 100644
--- a/pkgs/by-name/cl/clever-tools/package.nix
+++ b/pkgs/by-name/cl/clever-tools/package.nix
@@ -27,6 +27,8 @@ buildNpmPackage rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  makeWrapperArgs = [ "--set NO_UPDATE_NOTIFIER true" ];
+
   postInstall =
     lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
       installShellCompletion --cmd clever \
