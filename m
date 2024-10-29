From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] artifacts-credprovider: init at 1.3.0
Date: Tue, 29 Oct 2024 02:26:59 +0000
Message-ID: <352009.patch.89ab1316931f@nixpkgs.nixlore.dev>
In-Reply-To: <352009@nixpkgs.nixlore.dev>
References: <352009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352009/commits/89ab1316931f07054e7af2632424362e95bb1b90
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ar/artifacts-credprovider/package.nix     | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ar/artifacts-credprovider/package.nix

diff --git a/pkgs/by-name/ar/artifacts-credprovider/package.nix b/pkgs/by-name/ar/artifacts-credprovider/package.nix
new file mode 100644
index 000000000000..618da55f9ee2
--- /dev/null
+++ b/pkgs/by-name/ar/artifacts-credprovider/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchurl,
+  buildDotnetPackage,
+}:
+buildDotnetPackage rec {
+  pname = "artifacts-credprovider";
+  version = "1.3.0";
+
+  src = fetchurl {
+    url = "https://github.com/microsoft/artifacts-credprovider/releases/download/v${version}/Microsoft.Net8.NuGet.CredentialProvider.tar.gz";
+    hash = "sha256-WEssfdOKMjJ3WD/egD4wA69k+JdB9O/ZWM8RstRJGkA=";
+  };
+
+  dontBuild = true;
+  outputFiles = [ "netcore/*" ];
+
+  meta = {
+    description = "Automates the acquisition of credentials needed to restore NuGet packages as part of your .NET development workflow";
+    changelog = "https://github.com/microsoft/artifacts-credprovider/releases/tag/v${version}";
+    homepage = "https://github.com/microsoft/artifacts-credprovider";
+    license = lib.licenses.mit;
+    longDescription = ''
+      The Azure Artifacts Credential Provider automates the acquisition of credentials needed to restore NuGet packages as part of your .NET development workflow.
+      It integrates with MSBuild, dotnet, and NuGet(.exe) and works on Windows, Mac, and Linux.
+      Any time you want to use packages from an Azure Artifacts feed, the Credential Provider will automatically acquire and securely store a token on behalf of the NuGet client you're using
+    '';
+    maintainers = with lib.maintainers; [ khaneliman ];
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+    platforms = lib.platforms.all;
+  };
+}
