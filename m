From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fetchedMavenDeps: add impureEnvVars to FOD
Date: Fri, 27 Jun 2025 18:59:13 +0000
Message-ID: <420608.patch.c6d583c3da52@nixpkgs.nixlore.dev>
In-Reply-To: <420608@nixpkgs.nixlore.dev>
References: <420608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420608/commits/c6d583c3da526f49324d1b34bbad921a2438f9cd
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a fetcher, so impureEnvVars like HTTP_PROXY etc are ok to be
propagated into the FOD.
---
 pkgs/by-name/ma/maven/build-maven-package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/maven/build-maven-package.nix b/pkgs/by-name/ma/maven/build-maven-package.nix
index 0df9aaf66046..9888665a1f75 100644
--- a/pkgs/by-name/ma/maven/build-maven-package.nix
+++ b/pkgs/by-name/ma/maven/build-maven-package.nix
@@ -39,6 +39,8 @@ let
 
       JAVA_HOME = mvnJdk;
 
+      impureEnvVars = lib.fetchers.proxyImpureEnvVars;
+
       buildPhase =
         ''
           runHook preBuild
