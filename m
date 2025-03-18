From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] dotnet: stop logging nuget-to-json to deps.out
Date: Tue, 18 Mar 2025 23:42:16 +0000
Message-ID: <391116.patch.ed9357c48ffc@nixpkgs.nixlore.dev>
In-Reply-To: <391116@nixpkgs.nixlore.dev>
References: <391116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391116/commits/ed9357c48ffcde08cdb744c680c333595a0130c9
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stderr now propagates through msbuild in VMR builds, so this shouldn't
be necessary.

(cherry picked from commit 0f6c046817d5754e5f4164a53481a6e42032d29a)
---
 .../compilers/dotnet/record-downloaded-packages.proj            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/record-downloaded-packages.proj b/pkgs/development/compilers/dotnet/record-downloaded-packages.proj
index bb2a50bddf6b..87ede16716a3 100644
--- a/pkgs/development/compilers/dotnet/record-downloaded-packages.proj
+++ b/pkgs/development/compilers/dotnet/record-downloaded-packages.proj
@@ -6,7 +6,7 @@
       <_NuGetToNixPackageCache Include="$(ProjectDirectory)artifacts/source-build/self/package-cache/"/>
     </ItemGroup>
     <Exec
-      Command="nuget-to-json '@(_NuGetToNixPackageCache)' >'$(ProjectDirectory)deps.json' 2>'$(ProjectDirectory)deps.out'"
+      Command="nuget-to-json '@(_NuGetToNixPackageCache)' >'$(ProjectDirectory)deps.json'"
       WorkingDirectory="$(ProjectDirectory)"
       Condition="Exists('%(Identity)')"/>
   </Target>
