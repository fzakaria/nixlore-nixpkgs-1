From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] dotnet/update.sh: use absolute output path
Date: Thu, 15 May 2025 19:49:24 +0000
Message-ID: <407447.patch.a103a711684e@nixpkgs.nixlore.dev>
In-Reply-To: <407447@nixpkgs.nixlore.dev>
References: <407447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407447/commits/a103a711684ebe5daa5d6cf6b72021e5df0ac5b6
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
index 971ae38879f0..ad51bcaf31da 100755
--- a/pkgs/development/compilers/dotnet/update.sh
+++ b/pkgs/development/compilers/dotnet/update.sh
@@ -247,7 +247,7 @@ update() {
         return 1
     fi
 
-    : ${output:="$(dirname "${BASH_SOURCE[0]}")"/versions/$sem_version.nix}
+    : ${output:="$(realpath "$(dirname "${BASH_SOURCE[0]}")")"/versions/$sem_version.nix}
     echo "Generating $output"
 
     # Make sure the x.y version is properly passed to .NET release metadata url.
