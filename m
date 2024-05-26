From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corretto17: fix eval on darwin
Date: Sun, 26 May 2024 21:23:13 +0000
Message-ID: <314947.patch.a292fa38bdd4@nixpkgs.nixlore.dev>
In-Reply-To: <314947@nixpkgs.nixlore.dev>
References: <314947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314947/commits/a292fa38bdd437d6a99d4e5513e613d1f00c51bc
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/corretto/17.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/corretto/17.nix b/pkgs/development/compilers/corretto/17.nix
index c3c55a93f020..c557012e8cdb 100644
--- a/pkgs/development/compilers/corretto/17.nix
+++ b/pkgs/development/compilers/corretto/17.nix
@@ -30,5 +30,5 @@ corretto.overrideAttrs (final: prev: {
       url = "https://git.alpinelinux.org/aports/plain/community/openjdk17/FixNullPtrCast.patch?id=41e78a067953e0b13d062d632bae6c4f8028d91c";
       sha256 = "sha256-LzmSew51+DyqqGyyMw2fbXeBluCiCYsS1nCjt9hX6zo=";
     })
-    prev.patches;
+    (prev.patches or [ ]);
 })
