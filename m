From: "mdarocha" <git@mdarocha.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] buildDotnetModule: fix Ready2Run failing on .NET7 and above
Date: Wed, 15 Nov 2023 20:50:42 +0000
Message-ID: <267743.patch.ed64607e51e9@nixpkgs.nixlore.dev>
In-Reply-To: <267743@nixpkgs.nixlore.dev>
References: <267743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267743/commits/ed64607e51e9bb8291eae8aae8f8e24981e3dca0
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
