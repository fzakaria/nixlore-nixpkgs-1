From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] steamtinkerlaunch: use --replace-fail
Date: Sun, 13 Apr 2025 00:33:28 +0000
Message-ID: <398244.patch.bfc66f06eec9@nixpkgs.nixlore.dev>
In-Reply-To: <398244@nixpkgs.nixlore.dev>
References: <398244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398244/commits/bfc66f06eec9494f34577f751891ec37dfb84152
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steamtinkerlaunch/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/steamtinkerlaunch/package.nix b/pkgs/by-name/st/steamtinkerlaunch/package.nix
index fd8a6c8561f2..d9708a40ee62 100644
--- a/pkgs/by-name/st/steamtinkerlaunch/package.nix
+++ b/pkgs/by-name/st/steamtinkerlaunch/package.nix
@@ -91,7 +91,7 @@ stdenvNoCC.mkDerivation {
 
       cp -a $out/bin/steamtinkerlaunch $TMPDIR/steamtinkerlaunch
       # yad cannot print its version without a graphical session https://github.com/v1cont/yad/issues/277
-      substituteInPlace $TMPDIR/steamtinkerlaunch --replace ${yad} ${fakeYad}
+      substituteInPlace $TMPDIR/steamtinkerlaunch --replace-fail ${yad} ${fakeYad}
       HOME=$TMPDIR $TMPDIR/steamtinkerlaunch compat add
 
       cp -a $steamdir/compatibilitytools.d/SteamTinkerLaunch $steamcompattool
