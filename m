From: "Raphael Robatsch" <raphael-git@tapesoftware.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.rider: symlink dotnet-sdk again
Date: Sat, 14 Oct 2023 15:44:52 +0000
Message-ID: <261084.patch.812e28f49181@nixpkgs.nixlore.dev>
In-Reply-To: <261084@nixpkgs.nixlore.dev>
References: <261084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261084/commits/812e28f4918122c0d8c349482ee43d73fc0817f4
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib/ReSharperHost/linux-*/dotnet` does not exist, so that pattern
expands to nothing, and the ln command became just
`ln -s ${dotnet-sdk_7}`.
---
 pkgs/applications/editors/jetbrains/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index a6b692382c7d..720718cb7bb7 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -289,7 +289,10 @@ let
             lib/ReSharperHost/linux-*/ \
             plugins/dotCommon/DotFiles/linux-*/ \
             plugins/dotTrace/DotFiles/linux-*/
-          ln -s ${dotnet-sdk_7} lib/ReSharperHost/linux-*/dotnet
+
+          for dir in lib/ReSharperHost/linux-*; do
+            ln -s ${dotnet-sdk_7} $dir/dotnet
+          done
         )
       '';
     });
