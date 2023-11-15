From: "mdarocha" <git@mdarocha.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] dotnet-sdk_8: add ILLink.Tasks nuget package to fix trimmed build
Date: Wed, 15 Nov 2023 20:50:43 +0000
Message-ID: <267743.patch.0b12d22b64e3@nixpkgs.nixlore.dev>
In-Reply-To: <267743@nixpkgs.nixlore.dev>
References: <267743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267743/commits/0b12d22b64e3f223b6d8777b4a4100be314a65c9
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/update.sh        | 7 +++++++
 pkgs/development/compilers/dotnet/versions/8.0.nix | 1 +
 2 files changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
index cdbbe482d4e4..e0827bb7226b 100755
--- a/pkgs/development/compilers/dotnet/update.sh
+++ b/pkgs/development/compilers/dotnet/update.sh
@@ -281,6 +281,13 @@ sdk_packages () {
         )
     fi
 
+    # Packages that only apply to .NET 8 and up
+    if ! version_older "$version" "8"; then
+        pkgs+=( \
+            "Microsoft.NET.ILLink.Tasks" \
+        )
+    fi
+
     generate_package_list "$version" "${pkgs[@]}"
 }
 
diff --git a/pkgs/development/compilers/dotnet/versions/8.0.nix b/pkgs/development/compilers/dotnet/versions/8.0.nix
index c283a86f9498..7777da171491 100644
--- a/pkgs/development/compilers/dotnet/versions/8.0.nix
+++ b/pkgs/development/compilers/dotnet/versions/8.0.nix
@@ -173,6 +173,7 @@
       (fetchNuGet { pname = "runtime.osx-x64.Microsoft.DotNet.ILCompiler"; version = "8.0.0"; sha256 = "16jjak8m3r3myxxik1m1fgwxiway15z4prifsnxcs5aq18srdqkr"; })
       (fetchNuGet { pname = "runtime.win-arm64.Microsoft.DotNet.ILCompiler"; version = "8.0.0"; sha256 = "1jqdms2c4qxsyqrql7sk46mkrnh4ydqbknxc1d8zklyr39blrss9"; })
       (fetchNuGet { pname = "runtime.win-x64.Microsoft.DotNet.ILCompiler"; version = "8.0.0"; sha256 = "0mphkkdq7nmkb5gjad7z1yfgi84mwkd79wmnzsl9z5xxgn03qhgw"; })
+      (fetchNuGet { pname = "Microsoft.NET.ILLink.Tasks"; version = "8.0.0"; sha256 = "13y3bilk9rrrgsk9abks7xvpwp12zw150xcyi0diig2hqswys1h4"; })
     ];
   };
 }
