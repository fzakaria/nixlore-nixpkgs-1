From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/29] buildDotnetModule: respect self-contained setting in restore
Date: Mon, 25 Nov 2024 16:15:09 +0000
Message-ID: <359035.patch.fc393bafdd8e@nixpkgs.nixlore.dev>
In-Reply-To: <359035@nixpkgs.nixlore.dev>
References: <359035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359035/commits/fc393bafdd8e95a542947d7038dc636259e2babc
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aa0289eda408174dc490a729ed77d6542ec2e49d)
---
 .../build-dotnet-module/hooks/dotnet-configure-hook.sh      | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
index 4e08534f992e..aa7823331c42 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
@@ -24,6 +24,12 @@ dotnetConfigureHook() {
         local -r parallelFlag="--disable-parallel"
     fi
 
+    if [[ -n ${dotnetSelfContainedBuild-} ]]; then
+        dotnetRestoreFlagsArray+=("-p:SelfContained=true")
+    else
+        dotnetRestoreFlagsArray+=("-p:SelfContained=false")
+    fi
+
     dotnetRestore() {
         local -r projectFile="${1-}"
         for runtimeId in "${dotnetRuntimeIdsArray[@]}"; do
