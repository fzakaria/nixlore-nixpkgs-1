From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telepresence: fix compilation error
Date: Sat, 11 Jan 2025 15:08:48 +0000
Message-ID: <372616.r2544859712@nixpkgs.nixlore.dev>
In-Reply-To: <372616@nixpkgs.nixlore.dev>
References: <372616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372616#pullrequestreview-2544859712
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative fix:
```diff
--- a/pkgs/tools/networking/telepresence/default.nix
+++ b/pkgs/tools/networking/telepresence/default.nix
@@ -21,6 +21,7 @@ in
 pythonPackages.buildPythonPackage rec {
   pname = "telepresence";
   version = "0.109";
+  pyproject = true;

   src = fetchFromGitHub {
     owner = "telepresenceio";
@@ -29,7 +30,18 @@ pythonPackages.buildPythonPackage rec {
     sha256 = "1ccc8bzcdxp6rh6llk7grcnmyc05fq7dz5w0mifdzjv3a473hsky";
   };

-  nativeBuildInputs = [ makeWrapper ];
+  build-system = with pythonPackages; [
+    setuptools
+    versioneer
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  postPatch = ''
+    rm versioneer.py
+  '';

   postInstall = ''
     wrapProgram $out/bin/telepresence \
```
