From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] playerctl: enable zsh completions
Date: Tue, 10 Sep 2024 17:09:45 +0000
Message-ID: <341057.patch.0097acf56720@nixpkgs.nixlore.dev>
In-Reply-To: <341057@nixpkgs.nixlore.dev>
References: <341057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341057/commits/0097acf5672052e90c751f4c87617b9146c86a3f
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/playerctl/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/audio/playerctl/default.nix b/pkgs/tools/audio/playerctl/default.nix
index 8740c273eef3..e65f9a20989b 100644
--- a/pkgs/tools/audio/playerctl/default.nix
+++ b/pkgs/tools/audio/playerctl/default.nix
@@ -37,7 +37,8 @@ stdenv.mkDerivation rec {
   buildInputs = [ glib ];
 
   mesonFlags = [
-    "-Dbash-completions=true"
+    (lib.mesonBool "bash-completions" true)
+    (lib.mesonBool "zsh-completions" true)
     (lib.mesonBool "gtk-doc" withDocs)
   ];
 
