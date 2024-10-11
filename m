From: "mnv" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] zsh-nix-shell default.nix
Date: Fri, 11 Oct 2024 14:40:12 +0000
Message-ID: <347938.patch.553de1a2763d@nixpkgs.nixlore.dev>
In-Reply-To: <347938@nixpkgs.nixlore.dev>
References: <347938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347938/commits/553de1a2763dfa2005d7f46715a4528339021f53
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/zsh-nix-shell/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/shells/zsh/zsh-nix-shell/default.nix b/pkgs/shells/zsh/zsh-nix-shell/default.nix
index ddd21683d3b1..6585021b1f17 100644
--- a/pkgs/shells/zsh/zsh-nix-shell/default.nix
+++ b/pkgs/shells/zsh/zsh-nix-shell/default.nix
@@ -14,16 +14,16 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-Z6EYQdasvpl1P78poj9efnnLj7QQg13Me8x1Ryyw+dM=";
   };
 
-  strictDeps = true;
   buildInputs = [ bash ];
+
   installPhase = ''
-    install -D nix-shell.plugin.zsh --target-directory=$out/share/zsh-nix-shell
-    install -D scripts/* --target-directory=$out/share/zsh-nix-shell/scripts
+    install -D nix-shell.plugin.zsh --target-directory="$out/share/zsh-nix-shell"
+    install -D scripts/* --target-directory="$out/share/zsh-nix-shell/scripts"
   '';
 
   meta = with lib; {
-    description = "zsh plugin that lets you use zsh in nix-shell shell";
-    homepage = src.meta.homepage;
+    description = "zsh plugin that lets you use Zsh in nix-shell shell";
+    homepage = "https://github.com/chisui/zsh-nix-shell";
     license = licenses.bsd3;
     platforms = platforms.unix;
     maintainers = with maintainers; [ aw ];
