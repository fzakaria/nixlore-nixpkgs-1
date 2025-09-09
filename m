From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Tue, 09 Sep 2025 19:04:26 +0000
Message-ID: <293498.c3271941785@nixpkgs.nixlore.dev>
In-Reply-To: <293498@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#issuecomment-3271941785
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afh I would like to add something like this to make it easier to debug why a build is failing:

```patch
diff --git a/pkgs/os-specific/darwin/install-binary-package/default.nix b/pkgs/os-specific/darwin/install-binary-package/default.nix
index d1c9b2a8f238..339a464187ec 100644
--- a/pkgs/os-specific/darwin/install-binary-package/default.nix
+++ b/pkgs/os-specific/darwin/install-binary-package/default.nix
@@ -43,6 +43,14 @@ stdenvNoCC.mkDerivation (
         runHook preInstall
 
         mkdir -p $out/Applications
+
+        if [ ! -d "${appName}" ]; then
+          echo "ERROR: Application '${appName}' not found in the current directory"
+          echo "Contents of the current directory:"
+          find .
+          exit 1
+        fi
+
         cp -R "${appName}" $out/Applications
 
         runHook postInstall
```

What do you think, is that too un nix like to spit out so much information on a build failure?
