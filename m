From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/33] netexec: use callPackage instead of python3Packages.callPackage
Date: Thu, 03 Apr 2025 15:24:53 +0000
Message-ID: <395785.patch.1630cdaf863d@nixpkgs.nixlore.dev>
In-Reply-To: <395785@nixpkgs.nixlore.dev>
References: <395785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395785/commits/1630cdaf863d92c381563f39ce5e5012339ceac0
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 064733acb26e..8304b880ebd9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4192,7 +4192,7 @@ with pkgs;
 
   nanoemoji = with python3Packages; toPythonApplication nanoemoji;
 
-  netexec = python3Packages.callPackage ../tools/security/netexec { };
+  netexec = callPackage ../tools/security/netexec { };
 
   netdata = callPackage ../tools/system/netdata {
     protobuf = protobuf_21;
