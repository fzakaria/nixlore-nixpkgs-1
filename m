From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] dotnet: pipe update outputs to stderr
Date: Fri, 23 May 2025 01:45:37 +0000
Message-ID: <409985.patch.e585a70335d6@nixpkgs.nixlore.dev>
In-Reply-To: <409985@nixpkgs.nixlore.dev>
References: <409985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409985/commits/e585a70335d6678d8c71a2514ddc9ba25f1ee1cd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 06fd6358a1cca35106ee0e0531b55acc51ca1bd4)
---
 pkgs/development/compilers/dotnet/update.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/update.nix b/pkgs/development/compilers/dotnet/update.nix
index fc939045c0f6..3e5f4fffc35f 100644
--- a/pkgs/development/compilers/dotnet/update.nix
+++ b/pkgs/development/compilers/dotnet/update.nix
@@ -158,8 +158,8 @@ writeScript "update-dotnet-vmr.sh" ''
           }' > "${toOutputPath releaseInfoFile}"
 
       ${lib.escapeShellArg (toOutputPath ./update.sh)} \
-          -o ${lib.escapeShellArg (toOutputPath bootstrapSdkFile)} --sdk "$sdkVersion"
+          -o ${lib.escapeShellArg (toOutputPath bootstrapSdkFile)} --sdk "$sdkVersion" >&2
 
-      $(nix-build -A $UPDATE_NIX_ATTR_PATH.fetch-deps --no-out-link)
+      $(nix-build -A $UPDATE_NIX_ATTR_PATH.fetch-deps --no-out-link) >&2
   )
 ''
