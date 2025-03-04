From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] godot_4: compute commitHash in fetcher
Date: Tue, 04 Mar 2025 15:13:13 +0000
Message-ID: <387031.patch.621ebe0f84b3@nixpkgs.nixlore.dev>
In-Reply-To: <387031@nixpkgs.nixlore.dev>
References: <387031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387031/commits/621ebe0f84b323fd480a68bad2ed722ea548fee8
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/4/default.nix | 50 +++++++++++-----------
 1 file changed, 26 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/tools/godot/4/default.nix b/pkgs/development/tools/godot/4/default.nix
index 214a337d1716..b7d62e05a848 100644
--- a/pkgs/development/tools/godot/4/default.nix
+++ b/pkgs/development/tools/godot/4/default.nix
@@ -64,13 +64,28 @@ let
   attrs = finalAttrs: rec {
     pname = "godot4${suffix}";
     version = "4.3-stable";
-    commitHash = "77dcf97d82cbfe4e4615475fa52ca03da645dbd8";
 
     src = fetchFromGitHub {
       owner = "godotengine";
       repo = "godot";
-      rev = commitHash;
-      hash = "sha256-v2lBD3GEL8CoIwBl3UoLam0dJxkLGX0oneH6DiWkEsM=";
+      tag = version;
+      hash = "sha256-MzElflwXHWLgPtoOIhPLA00xX8eEdQsexZaGIEOzbj0=";
+      # Required for the commit hash to be included in the version number.
+      #
+      # `methods.py` reads the commit hash from `.git/HEAD` and manually follows
+      # refs.
+      #
+      # See also 'hash' in
+      # https://docs.godotengine.org/en/stable/classes/class_engine.html#class-engine-method-get-version-info
+      leaveDotGit = true;
+      # Only keep HEAD, because leaveDotGit is non-deterministic:
+      # https://github.com/NixOS/nixpkgs/issues/8567
+      postFetch = ''
+        hash=$(git -C "$out" rev-parse HEAD)
+        rm -r "$out"/.git
+        mkdir "$out"/.git
+        echo "$hash" > "$out"/.git/HEAD
+      '';
     };
 
     outputs = [
@@ -88,28 +103,15 @@ let
     # https://docs.godotengine.org/en/stable/classes/class_engine.html#class-engine-method-get-version-info
     BUILD_NAME = "nixpkgs";
 
-    # Required for the commit hash to be included in the version number.
-    #
-    # `methods.py` reads the commit hash from `.git/HEAD` and manually follows
-    # refs. Since we just write the hash directly, there is no need to emulate any
-    # other parts of the .git directory.
-    #
-    # See also 'hash' in
-    # https://docs.godotengine.org/en/stable/classes/class_engine.html#class-engine-method-get-version-info
-    preConfigure =
-      ''
-        mkdir -p .git
-        echo ${commitHash} > .git/HEAD
-      ''
-      + lib.optionalString withMono ''
-        # TODO: avoid pulling in dependencies of windows-only project
-        dotnet sln modules/mono/editor/GodotTools/GodotTools.sln \
-          remove modules/mono/editor/GodotTools/GodotTools.OpenVisualStudio/GodotTools.OpenVisualStudio.csproj
+    preConfigure = lib.optionalString withMono ''
+      # TODO: avoid pulling in dependencies of windows-only project
+      dotnet sln modules/mono/editor/GodotTools/GodotTools.sln \
+        remove modules/mono/editor/GodotTools/GodotTools.OpenVisualStudio/GodotTools.OpenVisualStudio.csproj
 
-        dotnet restore modules/mono/glue/GodotSharp/GodotSharp.sln
-        dotnet restore modules/mono/editor/GodotTools/GodotTools.sln
-        dotnet restore modules/mono/editor/Godot.NET.Sdk/Godot.NET.Sdk.sln
-      '';
+      dotnet restore modules/mono/glue/GodotSharp/GodotSharp.sln
+      dotnet restore modules/mono/editor/GodotTools/GodotTools.sln
+      dotnet restore modules/mono/editor/Godot.NET.Sdk/Godot.NET.Sdk.sln
+    '';
 
     # From: https://github.com/godotengine/godot/blob/4.2.2-stable/SConstruct
     sconsFlags = mkSconsFlagsFromAttrSet {
