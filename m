From: "GGG" <gggkiller2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] addNugetDeps.fetch-deps: remove `set -u`
Date: Thu, 19 Dec 2024 14:20:27 +0000
Message-ID: <366556.patch.ffcf6b781e9b@nixpkgs.nixlore.dev>
In-Reply-To: <366556@nixpkgs.nixlore.dev>
References: <366556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366556/commits/ffcf6b781e9bb18ceb86e0f836a8adb53c2d7c30
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was causing issues with other hooks and things used in the build for packages so I opted to remove it as it wasn't there to start with.
---
 pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh b/pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh
index 809f5c4b26d8..9bef944b4bd7 100644
--- a/pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh
+++ b/pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh
@@ -1,5 +1,5 @@
 # shellcheck shell=bash
-set -euo pipefail
+set -e
 
 export PATH="@binPath@:$PATH"
 
