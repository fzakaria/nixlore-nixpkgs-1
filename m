From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wafHook: do patchShebangs on $wafPath
Date: Sun, 06 Apr 2025 20:09:54 +0000
Message-ID: <396641.patch.db67e8f570a4@nixpkgs.nixlore.dev>
In-Reply-To: <396641@nixpkgs.nixlore.dev>
References: <396641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396641/commits/db67e8f570a4e8aa22de50b72ced9658f689dae1
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waf/setup-hook.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/waf/setup-hook.sh b/pkgs/by-name/wa/waf/setup-hook.sh
index e98a92ad8a35..7ce4f8e4abd1 100644
--- a/pkgs/by-name/wa/waf/setup-hook.sh
+++ b/pkgs/by-name/wa/waf/setup-hook.sh
@@ -3,7 +3,9 @@
 wafConfigurePhase() {
     runHook preConfigure
 
-    if ! [ -f "${wafPath:=./waf}" ]; then
+    if [ -f "${wafPath:=./waf}" ]; then
+        patchShebangs --build "${wafPath}"
+    else
         wafPath="@waf@/bin/waf"
     fi
 
