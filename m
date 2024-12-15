From: "FabianRig" <88741530+FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] technitium-dns-server: undo split / re-merge library and server
Date: Sun, 15 Dec 2024 19:45:33 +0000
Message-ID: <365428.patch.b872d33d149c@nixpkgs.nixlore.dev>
In-Reply-To: <365428@nixpkgs.nixlore.dev>
References: <365428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365428/commits/b872d33d149c4abe5b06b57a82f767dccb137367
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nuget-deps.json                           |  1 -
 .../technitium-dns-server-library/package.nix | 40 -------------------
 .../library-nuget-deps.json                   |  1 +
 .../te/technitium-dns-server/package.nix      | 29 +++++++++++---
 4 files changed, 25 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/te/technitium-dns-server-library/nuget-deps.json
 delete mode 100644 pkgs/by-name/te/technitium-dns-server-library/package.nix
 create mode 100644 pkgs/by-name/te/technitium-dns-server/library-nuget-deps.json

diff --git a/pkgs/by-name/te/technitium-dns-server-library/nuget-deps.json b/pkgs/by-name/te/technitium-dns-server-library/nuget-deps.json
deleted file mode 100644
index fe51488c7066..000000000000
--- a/pkgs/by-name/te/technitium-dns-server-library/nuget-deps.json
+++ /dev/null
@@ -1 +0,0 @@
-[]
diff --git a/pkgs/by-name/te/technitium-dns-server-library/package.nix b/pkgs/by-name/te/technitium-dns-server-library/package.nix
deleted file mode 100644
index 5645de4321b5..000000000000
--- a/pkgs/by-name/te/technitium-dns-server-library/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildDotnetModule,
-  fetchFromGitHub,
-  dotnetCorePackages,
-  nix-update-script,
-}:
-buildDotnetModule rec {
-  pname = "technitium-dns-server-library";
-  version = "dns-server-v13.2";
-
-  src = fetchFromGitHub {
-    owner = "TechnitiumSoftware";
-    repo = "TechnitiumLibrary";
-    tag = version;
-    hash = "sha256-stfxYe0flE1daPuXw/GAgY52ZD7pkqnBIBvmSVPWWjI=";
-    name = "${pname}-${version}";
-  };
-
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-
-  nugetDeps = ./nuget-deps.json;
-
-  projectFile = [
-    "TechnitiumLibrary.ByteTree/TechnitiumLibrary.ByteTree.csproj"
-    "TechnitiumLibrary.Net/TechnitiumLibrary.Net.csproj"
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    changelog = "https://github.com/TechnitiumSoftware/DnsServer/blob/master/CHANGELOG.md";
-    description = "Library for Authorative and Recursive DNS server for Privacy and Security";
-    homepage = "https://github.com/TechnitiumSoftware/DnsServer";
-    license = lib.licenses.gpl3Only;
-    mainProgram = "technitium-dns-server-library";
-    maintainers = with lib.maintainers; [ fabianrig ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/te/technitium-dns-server/library-nuget-deps.json b/pkgs/by-name/te/technitium-dns-server/library-nuget-deps.json
new file mode 100644
index 000000000000..fe51488c7066
--- /dev/null
+++ b/pkgs/by-name/te/technitium-dns-server/library-nuget-deps.json
@@ -0,0 +1 @@
+[]
diff --git a/pkgs/by-name/te/technitium-dns-server/package.nix b/pkgs/by-name/te/technitium-dns-server/package.nix
index 60b6090621e4..fe4ae659d32a 100644
--- a/pkgs/by-name/te/technitium-dns-server/package.nix
+++ b/pkgs/by-name/te/technitium-dns-server/package.nix
@@ -3,10 +3,31 @@
   buildDotnetModule,
   fetchFromGitHub,
   dotnetCorePackages,
-  technitium-dns-server-library,
   nixosTests,
-  nix-update-script,
 }:
+let
+  technitium-library = buildDotnetModule rec {
+    pname = "TechnitiumLibrary";
+    version = "13.2";
+
+    src = fetchFromGitHub {
+      owner = "TechnitiumSoftware";
+      repo = "TechnitiumLibrary";
+      tag = "dns-server-v${version}";
+      hash = "sha256-stfxYe0flE1daPuXw/GAgY52ZD7pkqnBIBvmSVPWWjI=";
+      name = "${pname}-${version}";
+    };
+
+    dotnet-sdk = dotnetCorePackages.sdk_8_0;
+
+    nugetDeps = ./library-nuget-deps.json;
+
+    projectFile = [
+      "TechnitiumLibrary.ByteTree/TechnitiumLibrary.ByteTree.csproj"
+      "TechnitiumLibrary.Net/TechnitiumLibrary.Net.csproj"
+    ];
+  };
+in
 buildDotnetModule rec {
   pname = "technitium-dns-server";
   version = "13.2";
@@ -29,7 +50,7 @@ buildDotnetModule rec {
   # move dependencies from TechnitiumLibrary to the expected directory
   preBuild = ''
     mkdir -p ../TechnitiumLibrary/bin
-    cp -r ${technitium-dns-server-library}/lib/${technitium-dns-server-library.pname}/* ../TechnitiumLibrary/bin/
+    cp -r ${technitium-library}/lib/TechnitiumLibrary/* ../TechnitiumLibrary/bin/
   '';
 
   postFixup = ''
@@ -40,8 +61,6 @@ buildDotnetModule rec {
     inherit (nixosTests) technitium-dns-server;
   };
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     changelog = "https://github.com/TechnitiumSoftware/DnsServer/blob/master/CHANGELOG.md";
     description = "Authorative and Recursive DNS server for Privacy and Security";
