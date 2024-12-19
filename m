From: "tropf" <tropf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] inkscape-extensions.inkstitch: provide version number
Date: Thu, 19 Dec 2024 18:19:56 +0000
Message-ID: <366606.patch.e74bd37a8c15@nixpkgs.nixlore.dev>
In-Reply-To: <366606@nixpkgs.nixlore.dev>
References: <366606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366606/commits/e74bd37a8c15f1c96e8f9c8e5728438dafcce4c2
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overwrite the version number shown in inkstitch's about dialog. Without
this option, only 'manual' (without a version number) is shown.
---
 .../graphics/inkscape/extensions/inkstitch/default.nix       | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix b/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix
index 5b55b6f76f3e..298be459e3f6 100644
--- a/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix
+++ b/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix
@@ -51,6 +51,11 @@ python3.pkgs.buildPythonApplication {
 
   inherit dependencies;
 
+  env = {
+    # to overwrite version string
+    GITHUB_REF = version;
+    BUILD = "nixpkgs";
+  };
   makeFlags = [ "manual" ];
 
   installPhase = ''
