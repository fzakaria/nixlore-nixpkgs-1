From: "Terje Larsen" <terlar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] d2: use installAgentSkills hook
Date: Fri, 11 Dec 2026 19:55:55 +0000
Message-ID: <600987.patch.29ad94cb196f@nixpkgs.nixlore.dev>
In-Reply-To: <600987@nixpkgs.nixlore.dev>
References: <600987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600987/commits/29ad94cb196f2387572e7585c2de57415764da4c
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211195555.5k4fwEzgU1nPGVP8zG_ns9NySEwbu8pLO2PIpGsH18w@z>

---
 pkgs/by-name/d2/d2/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/d2/d2/package.nix b/pkgs/by-name/d2/d2/package.nix
index cbb2f22bd4bb..1c27451a4f27 100644
--- a/pkgs/by-name/d2/d2/package.nix
+++ b/pkgs/by-name/d2/d2/package.nix
@@ -3,6 +3,7 @@
   buildGo127Module,
   fetchFromGitHub,
   installShellFiles,
+  installAgentSkills,
   git,
   testers,
   d2,
@@ -37,7 +38,10 @@ buildGo127Module (finalAttrs: {
     "-X github.com/d2lang/d2/lib/version.Version=v${finalAttrs.version}"
   ];
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    installAgentSkills
+  ];
 
   nativeCheckInputs = [ git ];
 
