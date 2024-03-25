From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] xcbuild: use runPhase to run a phase manually
Date: Mon, 25 Mar 2024 23:26:38 +0000
Message-ID: <299045.patch.3a977862acc9@nixpkgs.nixlore.dev>
In-Reply-To: <299045@nixpkgs.nixlore.dev>
References: <299045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299045/commits/3a977862acc97809855f358092cada283ee15159
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/xcbuild/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/xcbuild/wrapper.nix b/pkgs/development/tools/xcbuild/wrapper.nix
index 9c8c846e5cca..7d26d7098a29 100644
--- a/pkgs/development/tools/xcbuild/wrapper.nix
+++ b/pkgs/development/tools/xcbuild/wrapper.nix
@@ -163,5 +163,5 @@ runCommand "xcodebuild-${xcbuild.version}" {
     ln -s ${xcbuild}/bin/$bin $out/bin/$bin
   done
 
-  fixupPhase
+  runPhase fixupPhase
 ''
