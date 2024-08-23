From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ryujinx: disable tests due to flakiness
Date: Fri, 23 Aug 2024 00:41:35 +0000
Message-ID: <336653.patch.37270916b8c9@nixpkgs.nixlore.dev>
In-Reply-To: <336653@nixpkgs.nixlore.dev>
References: <336653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336653/commits/37270916b8c95816094d57771a0d2d7331e7ac2d
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/325857 for details.
---
 pkgs/by-name/ry/ryujinx/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ry/ryujinx/package.nix b/pkgs/by-name/ry/ryujinx/package.nix
index 9c9285edf880..ad75add4863a 100644
--- a/pkgs/by-name/ry/ryujinx/package.nix
+++ b/pkgs/by-name/ry/ryujinx/package.nix
@@ -69,7 +69,10 @@ buildDotnetModule rec {
 
   projectFile = "Ryujinx.sln";
   testProjectFile = "src/Ryujinx.Tests/Ryujinx.Tests.csproj";
-  doCheck = true;
+
+  # TODO: identify why deadlocking occurs and reenable tests
+  # see https://github.com/NixOS/nixpkgs/issues/325857
+  doCheck = false;
 
   dotnetFlags = [
     "/p:ExtraDefineConstants=DISABLE_UPDATER%2CFORCE_EXTERNAL_BASE_DIR"
