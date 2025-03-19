From: "Daylin Morgan" <me@dayl.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add a newline with each switch
Date: Wed, 19 Mar 2025 15:25:47 +0000
Message-ID: <391298.patch.6fe450678eb4@nixpkgs.nixlore.dev>
In-Reply-To: <391298@nixpkgs.nixlore.dev>
References: <391298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391298/commits/6fe450678eb48f54a8e32ce78382762f4835541c
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nim_builder/nim_builder.nim | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nim_builder/nim_builder.nim b/pkgs/by-name/ni/nim_builder/nim_builder.nim
index ec1d3ccb45b9..6339645bb4ad 100644
--- a/pkgs/by-name/ni/nim_builder/nim_builder.nim
+++ b/pkgs/by-name/ni/nim_builder/nim_builder.nim
@@ -89,7 +89,7 @@ proc configurePhase*() =
       else: fmWrite
   var cfg = newFileStream(configFilePath, mode)
   proc switch(key, val: string) =
-    cfg.writeLine("switch(", key.escape, ",", val.escape, ")")
+    cfg.writeLine("\nswitch(", key.escape, ",", val.escape, ")")
   switch("backend", nf.getNimbleValue("backend", "c"))
   switch("nimcache", getEnv("NIX_BUILD_TOP", ".") / "nimcache")
   if getEnvBool("nimRelease", true):
