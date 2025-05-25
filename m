From: "Ben Brown" <ben@demerara.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timewarrior: Install fish and zsh completions
Date: Sun, 25 May 2025 09:52:15 +0000
Message-ID: <410750.patch.0695b7b7044b@nixpkgs.nixlore.dev>
In-Reply-To: <410750@nixpkgs.nixlore.dev>
References: <410750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410750/commits/0695b7b7044b8f94ab2666343363ec4b58edd2bf
X-GitHub-Login: benjamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timewarrior/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/timewarrior/package.nix b/pkgs/by-name/ti/timewarrior/package.nix
index a525b591c614..51c68203282f 100644
--- a/pkgs/by-name/ti/timewarrior/package.nix
+++ b/pkgs/by-name/ti/timewarrior/package.nix
@@ -29,7 +29,9 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     installShellCompletion --cmd timew \
-      --bash completion/timew-completion.bash
+      --bash completion/timew-completion.bash \
+      --fish completion/timew.fish \
+      --zsh completion/timew.zsh
   '';
 
   meta = with lib; {
