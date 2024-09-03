From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sonarr: remove nuget-config.patch
Date: Tue, 03 Sep 2024 09:46:50 +0000
Message-ID: <339220.patch.b237a5f4d855@nixpkgs.nixlore.dev>
In-Reply-To: <339220@nixpkgs.nixlore.dev>
References: <339220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339220/commits/b237a5f4d8554343dff951f2f98954d8bfefa6f2
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonarr/nuget-config.patch | 9 ---------
 pkgs/by-name/so/sonarr/package.nix        | 4 ----
 2 files changed, 13 deletions(-)
 delete mode 100644 pkgs/by-name/so/sonarr/nuget-config.patch

diff --git a/pkgs/by-name/so/sonarr/nuget-config.patch b/pkgs/by-name/so/sonarr/nuget-config.patch
deleted file mode 100644
index c844b419d7a5..000000000000
--- a/pkgs/by-name/so/sonarr/nuget-config.patch
+++ /dev/null
@@ -1,9 +0,0 @@
-Move NuGet configuration file to the source root where Nixpkgs .NET
-build infrastructure expects to find it.
-
-https://github.com/NixOS/nixpkgs/pull/291640#discussion_r1601841807
-
-diff --git a/src/NuGet.Config b/NuGet.Config
-similarity index 100%
-rename from src/NuGet.Config
-rename to NuGet.Config
diff --git a/pkgs/by-name/so/sonarr/package.nix b/pkgs/by-name/so/sonarr/package.nix
index 2be164f25415..cf479daa815b 100644
--- a/pkgs/by-name/so/sonarr/package.nix
+++ b/pkgs/by-name/so/sonarr/package.nix
@@ -34,10 +34,6 @@ buildDotnetModule {
   pname = "sonarr";
   inherit version src;
 
-  patches = [
-    ./nuget-config.patch
-  ];
-
   strictDeps = true;
   nativeBuildInputs = [ nodejs yarn prefetch-yarn-deps fixup-yarn-lock ];
 
