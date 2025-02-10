From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] linux-manual: rely on SOURCE_DATE_EPOCH instead of stat
Date: Mon, 10 Feb 2025 19:29:32 +0000
Message-ID: <380978.patch.192ae83bd19b@nixpkgs.nixlore.dev>
In-Reply-To: <380978@nixpkgs.nixlore.dev>
References: <380978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380978/commits/192ae83bd19b3a8fa70da2b41d955d3b87d025c8
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-manual/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/linux-manual/package.nix b/pkgs/by-name/li/linux-manual/package.nix
index d6e112693eb4..86e77a03144d 100644
--- a/pkgs/by-name/li/linux-manual/package.nix
+++ b/pkgs/by-name/li/linux-manual/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
     mandir=$out/share/man/man9
     mkdir -p $mandir
 
-    KBUILD_BUILD_TIMESTAMP=$(stat -c %Y Makefile) \
+    KBUILD_BUILD_TIMESTAMP="$(date -u -d "@$SOURCE_DATE_EPOCH")" \
     grep -F -l -Z \
       --exclude-dir Documentation \
       --exclude-dir tools \
