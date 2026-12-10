From: "Albert Bogusz" <albert@bogusz.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] dotnet: Fix Zsh completions
Date: Thu, 10 Dec 2026 13:21:26 +0000
Message-ID: <600349.patch.83ef510279f4@nixpkgs.nixlore.dev>
In-Reply-To: <600349@nixpkgs.nixlore.dev>
References: <600349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600349/commits/83ef510279f4a007e8c1b8b3d7b1bc20fb442500
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/completions/dotnet.zsh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/completions/dotnet.zsh b/pkgs/development/compilers/dotnet/completions/dotnet.zsh
index 0d8569b9391b..034385d45b23 100644
--- a/pkgs/development/compilers/dotnet/completions/dotnet.zsh
+++ b/pkgs/development/compilers/dotnet/completions/dotnet.zsh
@@ -1,6 +1,8 @@
+#compdef dotnet
+
 # zsh parameter completion for the dotnet CLI
 
-_dotnet_zsh_complete()
+_dotnet()
 {
   local completions=("$(dotnet complete "$words")")
 
@@ -14,5 +16,3 @@ _dotnet_zsh_complete()
   # This is not a variable assignment, don't remove spaces!
   _values = "${(ps:\n:)completions}"
 }
-
-compdef _dotnet_zsh_complete dotnet
