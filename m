From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] dotnet-sdk: disable msbuild terminal logger
Date: Tue, 20 Aug 2024 02:35:13 +0000
Message-ID: <335969.patch.858f0456cf96@nixpkgs.nixlore.dev>
In-Reply-To: <335969@nixpkgs.nixlore.dev>
References: <335969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335969/commits/858f0456cf96377c4e0c9e27fb32cfb8433dfba0
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes intermittent ArgumentOutOfRangeExceptions when building
certain packages (e.g. roslyn-ls).
---
 pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh b/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
index 33a6089663a9..cac55cb56017 100644
--- a/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
+++ b/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
@@ -1,5 +1,6 @@
 # shellcheck shell=bash disable=SC2154
 export MSBUILDALWAYSOVERWRITEREADONLYFILES=1
+export MSBUILDTERMINALLOGGER=false
 
 declare -Ag _nugetInputs
 
