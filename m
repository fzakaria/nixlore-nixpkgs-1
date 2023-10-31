From: "mdarocha" <git@mdarocha.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuget: allow aarch64-linux and darwin builds
Date: Tue, 31 Oct 2023 16:52:09 +0000
Message-ID: <264619.patch.a249a7617340@nixpkgs.nixlore.dev>
In-Reply-To: <264619@nixpkgs.nixlore.dev>
References: <264619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264619/commits/a249a761734074e549348501c860a41d63d24c46
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nuget/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/nuget/package.nix b/pkgs/by-name/nu/nuget/package.nix
index ff262c68ff64..6bf41690a2ea 100644
--- a/pkgs/by-name/nu/nuget/package.nix
+++ b/pkgs/by-name/nu/nuget/package.nix
@@ -45,6 +45,6 @@ stdenv.mkDerivation (attrs: {
     license = licenses.mit;
     sourceProvenance = [ sourceTypes.binaryBytecode ];
     maintainers = [ maintainers.mdarocha ];
-    platforms = [ "x86_64-linux" ];
+    inherit (mono.meta) platforms;
   };
 })
