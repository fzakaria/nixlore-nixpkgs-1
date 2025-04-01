From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/72] fix wfs-fuse command line
Date: Tue, 01 Apr 2025 12:37:13 +0000
Message-ID: <395161.patch.919f8c82f414@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/919f8c82f414dd09b81b5e655622201ff340fee3
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 wfs-fuse/src/main.cpp | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/wfs-fuse/src/main.cpp b/wfs-fuse/src/main.cpp
index 95d016c635c6..c7389e175f87 100644
--- a/wfs-fuse/src/main.cpp
+++ b/wfs-fuse/src/main.cpp
@@ -197,10 +197,7 @@ int main(int argc, char* argv[]) {
   if (param.is_help) {
     return 0;
   }
-  if (!param.type) {
-    printf("Missing type (--otp)\n");
-    return 1;
-  }
+
   is_usb = !param.type || !strcmp(param.type, "usb");
   is_mlc = param.type && !strcmp(param.type, "mlc");
   is_plain = param.type && !strcmp(param.type, "plain");
