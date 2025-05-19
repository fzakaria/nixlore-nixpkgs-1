From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] donpapi: mark as broken on darwin
Date: Mon, 19 May 2025 17:34:54 +0000
Message-ID: <408804.patch.d073665f0454@nixpkgs.nixlore.dev>
In-Reply-To: <408804@nixpkgs.nixlore.dev>
References: <408804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408804/commits/d073665f0454867c49c7ca3fddf4b0047794b8bb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/donpapi/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/do/donpapi/package.nix b/pkgs/by-name/do/donpapi/package.nix
index b6d201ebfe67..0d3e0b29ef2c 100644
--- a/pkgs/by-name/do/donpapi/package.nix
+++ b/pkgs/by-name/do/donpapi/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   python3,
   fetchFromGitHub,
 }:
@@ -45,5 +46,6 @@ python3.pkgs.buildPythonApplication rec {
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ fab ];
     mainProgram = "donpapi";
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
