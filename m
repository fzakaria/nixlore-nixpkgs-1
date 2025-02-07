From: "FlameFlag" <57304299+FlameFlag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yazi: use `lib.getExe'`
Date: Fri, 07 Feb 2025 13:32:49 +0000
Message-ID: <380092.patch.f698e18f9b90@nixpkgs.nixlore.dev>
In-Reply-To: <380092@nixpkgs.nixlore.dev>
References: <380092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380092/commits/f698e18f9b904c02a1c43e1f40751ecc2b77c4c4
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/package.nix b/pkgs/by-name/ya/yazi/package.nix
index b3b7c0b3b76a..7248aa46f9f3 100644
--- a/pkgs/by-name/ya/yazi/package.nix
+++ b/pkgs/by-name/ya/yazi/package.nix
@@ -99,8 +99,8 @@ runCommand yazi-unwrapped.name
   ''
     mkdir -p "$out/bin"
     ln -s "${yazi-unwrapped}/share" "$out/share"
-    ln -s ${yazi-unwrapped}/bin/ya "$out/bin/ya"
-    makeWrapper ${yazi-unwrapped}/bin/yazi "$out/bin/yazi" \
+    ln -s ${lib.getExe' yazi-unwrapped "ya"} "$out/bin/ya"
+    makeWrapper ${lib.getExe' yazi-unwrapped "yazi"} "$out/bin/yazi" \
       --prefix PATH : ${lib.makeBinPath runtimePaths} \
       ${lib.optionalString (configHome != null) "--set YAZI_CONFIG_HOME ${configHome}"}
   ''
