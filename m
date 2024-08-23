From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/36] dotnet-fixup-hook: remove confusing logs
Date: Fri, 23 Aug 2024 17:54:39 +0000
Message-ID: <336824.patch.e05c0c4f9804@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824/commits/e05c0c4f98048199d7b86e5986da39d06dfff000
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh     | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh
index a9701f2898b2..ca16993388ff 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh
@@ -62,8 +62,6 @@ dotnetFromEnv'
 }
 
 dotnetFixupHook() {
-    echo "Executing dotnetFixupPhase"
-
     local -r dotnetInstallPath="${dotnetInstallPath-$out/lib/$pname}"
 
     local executable executableBasename
@@ -94,8 +92,6 @@ dotnetFixupHook() {
             wrapDotnetProgram "$executable" "$out/bin/$executableBasename" \;
         done < <(find "$dotnetInstallPath" ! -name "*.dll" -executable -type f -print0)
     fi
-
-    echo "Finished dotnetFixupPhase"
 }
 
 if [[ -z "${dontDotnetFixup-}" ]]; then
