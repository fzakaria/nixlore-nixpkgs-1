From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-cinnabar: disable version check
Date: Sun, 22 Dec 2024 19:48:52 +0000
Message-ID: <367438.patch.31627c7c0222@nixpkgs.nixlore.dev>
In-Reply-To: <367438@nixpkgs.nixlore.dev>
References: <367438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367438/commits/31627c7c0222fdcbe540e970607765d591d074ff
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not very useful when installed via Nix, and is generally undesirable
telemetry. This has the slight downside that new default features may
need to be audited upon version updates, current upstream master has
more upstream features but they are for determining the version via Git,
which also doesn’t apply to us.
---
 pkgs/applications/version-management/git-cinnabar/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/version-management/git-cinnabar/default.nix b/pkgs/applications/version-management/git-cinnabar/default.nix
index 5a1661f1ac9d..a2419364cdec 100644
--- a/pkgs/applications/version-management/git-cinnabar/default.nix
+++ b/pkgs/applications/version-management/git-cinnabar/default.nix
@@ -45,6 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  # Disable automated version-check
+  buildNoDefaultFeatures = true;
+  checkNoDefaultFeatures = true;
+
   installPhase = ''
     runHook preInstall
 
