From: "Jasper Chan" <jasperchan515@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkNugetDeps: unescape url encoded paths
Date: Sat, 24 Aug 2024 21:46:57 +0000
Message-ID: <337096.patch.547329d10583@nixpkgs.nixlore.dev>
In-Reply-To: <337096@nixpkgs.nixlore.dev>
References: <337096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337096/commits/547329d10583e611b0a8bff439e116ec3d6ac3a1
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/make-nuget-deps/default.nix        | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
index 341ab82ccddb..5d74f14968c4 100644
--- a/pkgs/build-support/dotnet/make-nuget-deps/default.nix
+++ b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
@@ -39,8 +39,28 @@ lib.makeOverridable(
           ];
 
           unpackPhase = ''
+            runHook preUnpack
+
             unzip -nq $src
             chmod -R +rw .
+
+            function unescapeNupkgPaths () {
+              for e in *
+              do
+                t="$(e=''${e/\\/\\\\} && echo -e ''${e//%/\\x})"
+                [ "$t" != "$e" ] && mv -vn "$e" "$t"
+                if [ -d "$t" ]
+                then
+                  cd "$t"
+                  unescapeNupkgPaths
+                  cd ..
+                fi
+              done
+            }
+
+            unescapeNupkgPaths
+
+            runHook postUnpack
           '';
 
           prePatch = ''
@@ -53,10 +73,14 @@ lib.makeOverridable(
           '';
 
           installPhase = ''
+            runHook preInstall
+
             dir=$out/share/nuget/packages/${lib.toLower pname}/${lib.toLower version}
             mkdir -p $dir
             cp -r . $dir
             echo {} > "$dir"/.nupkg.metadata
+
+            runHook postInstall
           '';
 
           preFixup = ''
