From: "Konrad Malik" <konrad.malik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roslyn-ls: remove useDotnetFromEnv
Date: Thu, 08 May 2025 14:22:37 +0000
Message-ID: <405264.patch.73093def2efe@nixpkgs.nixlore.dev>
In-Reply-To: <405264@nixpkgs.nixlore.dev>
References: <405264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405264/commits/73093def2efe3d90099f5cdc9dfaca287db4410a
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

roslyn-ls required dotnet 9.0 now. If we try to start the current package in a solution that is based on dotnet 8, it won't start.
---
 pkgs/by-name/ro/roslyn-ls/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ro/roslyn-ls/package.nix b/pkgs/by-name/ro/roslyn-ls/package.nix
index 790be6a3697b..323db5f92ec2 100644
--- a/pkgs/by-name/ro/roslyn-ls/package.nix
+++ b/pkgs/by-name/ro/roslyn-ls/package.nix
@@ -45,7 +45,6 @@ buildDotnetModule rec {
   # https://github.com/dotnet/vscode-csharp/blob/main/package.json
   version = "5.0.0-1.25204.1";
   projectFile = "src/LanguageServer/${project}/${project}.csproj";
-  useDotnetFromEnv = true;
   nugetDeps = ./deps.json;
 
   nativeBuildInputs = [ jq ];
