From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] smplayer: fix hash after upstream replaced their git tag
Date: Sun, 15 Jun 2025 07:19:36 +0000
Message-ID: <416891.patch.f16b695b987d@nixpkgs.nixlore.dev>
In-Reply-To: <416891@nixpkgs.nixlore.dev>
References: <416891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416891/commits/f16b695b987debbb70f7007ce1ca42b0f8cf685d
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our smplayer package received a normal update with commit
https://github.com/NixOS/nixpkgs/commit/8d99101d35fdfbbff0465dd899334321eee61363 .
After that commit and a corresponding pull request
got created with https://github.com/NixOS/nixpkgs/pull/415020 ,
upstream apparently added a new commit
https://github.com/smplayer-dev/smplayer/commit/b62faa90efb6c6be8e0938a42e70fbfb3916feb6
to their repository, and replaced the git tag (release tag)
https://github.com/smplayer-dev/smplayer/releases/tag/v25.6.0 .
This tag previously pointed to
https://github.com/smplayer-dev/smplayer/commit/4a27de33a4cab71215002f138daab1e3c69ca7ef
for which the old nixpkgs hash is valid.

Due to the invalidation of the old git tag,
we have to adapt our source hash.
---
 pkgs/by-name/sm/smplayer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sm/smplayer/package.nix b/pkgs/by-name/sm/smplayer/package.nix
index 8df2beda185c..437f21ab0239 100644
--- a/pkgs/by-name/sm/smplayer/package.nix
+++ b/pkgs/by-name/sm/smplayer/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "smplayer-dev";
     repo = "smplayer";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-dyUT8PdvsFZsEZQNSsC2TQd90KOrY9FIb9Do+JKdUHs=";
+    hash = "sha256-txGz6v9hkvnrmVmBHsi1B2eC/iNT1tg4dU5AcMsSCic=";
   };
 
   nativeBuildInputs = [
