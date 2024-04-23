From: "mdarocha" <git@mdarocha.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildDotnetModule: fix PublishAOT failing on .NET7 and above
Date: Tue, 23 Apr 2024 02:41:04 +0000
Message-ID: <306161.patch.014b84e9772f@nixpkgs.nixlore.dev>
In-Reply-To: <306161@nixpkgs.nixlore.dev>
References: <306161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306161/commits/014b84e9772fcf0efd23138bf547c11f512694eb
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The necessary libraries require patchelf to successfully publish a
Native AOT package.

jitinterface_x64.so: cannot open shared object file: No such file or directory
---
 .../dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh   | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
index c046fc3c306b..52ba4d9e9810 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
@@ -69,6 +69,8 @@ EOF
                 "$binary"
 
             patchelf --set-rpath "@libPath@" "$binary"
+            # fixes crossgen2 on .NET7+ and other binaries that are bundled with libraries
+            patchelf --add-rpath '$ORIGIN' "$binary"
         fi
     done
 
