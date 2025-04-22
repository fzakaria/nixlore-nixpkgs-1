From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] godot-mono: fix DOTNET_ROOT
Date: Tue, 22 Apr 2025 18:24:06 +0000
Message-ID: <400897.patch.da9f85d9cc7c@nixpkgs.nixlore.dev>
In-Reply-To: <400897@nixpkgs.nixlore.dev>
References: <400897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400897/commits/da9f85d9cc7cc20168ec80afa3aca9da8bbe35ae
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index 17c624b59e23..4304ed3b8c06 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -229,7 +229,7 @@ let
       + lib.optionalString withMono ''
         cp -r bin/GodotSharp/ $out/bin/
         wrapProgram $out/bin/godot4${suffix} \
-          --set DOTNET_ROOT ${dotnet-sdk} \
+          --set DOTNET_ROOT ${dotnet-sdk}/share/dotnet \
           --prefix PATH : "${
             lib.makeBinPath [
               dotnet-sdk
