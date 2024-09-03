From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sonarr: disable SourceLink and Sentry uploads during build
Date: Tue, 03 Sep 2024 09:46:48 +0000
Message-ID: <339220.patch.2dc1d41d6c33@nixpkgs.nixlore.dev>
In-Reply-To: <339220@nixpkgs.nixlore.dev>
References: <339220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339220/commits/2dc1d41d6c33f7217d1d469079e02d0b92059f3a
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suppresses log spam during build for the functionality that is not
available in the Nix sandbox.
---
 pkgs/by-name/so/sonarr/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/so/sonarr/package.nix b/pkgs/by-name/so/sonarr/package.nix
index 6ba68993bf49..e26b5b75e982 100644
--- a/pkgs/by-name/so/sonarr/package.nix
+++ b/pkgs/by-name/so/sonarr/package.nix
@@ -96,6 +96,9 @@ buildDotnetModule {
   dotnetFlags = [
     "--property:TargetFramework=net6.0"
     "--property:EnableAnalyzers=false"
+    "--property:SentryUploadSymbols=false"
+    "--property:EnableSourceLink=false"
+    "--property:EnableSourceControlManagerQueries=false"
     # Override defaults in src/Directory.Build.props that use current time.
     "--property:Copyright=Copyright 2014-2024 sonarr.tv (GNU General Public v3)"
     "--property:AssemblyVersion=${version}"
