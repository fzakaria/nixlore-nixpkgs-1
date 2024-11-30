From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] runInLinuxVM: add simple structuredAttrs test
Date: Sat, 30 Nov 2024 12:56:51 +0000
Message-ID: <360413.patch.de7867c22629@nixpkgs.nixlore.dev>
In-Reply-To: <360413@nixpkgs.nixlore.dev>
References: <360413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360413/commits/de7867c2262968f54c74a22b89e9ee0a19f3c83a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/test.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/vm/test.nix b/pkgs/build-support/vm/test.nix
index 50dbfeb750be..620bf232a45c 100644
--- a/pkgs/build-support/vm/test.nix
+++ b/pkgs/build-support/vm/test.nix
@@ -24,6 +24,7 @@ in
   buildPatchelfInVM = runInLinuxVM patchelf;
 
   buildHelloInVM = runInLinuxVM hello;
+  buildStructuredAttrsHelloInVM = runInLinuxVM (hello.overrideAttrs { __structuredAttrs = true; });
 
   buildPcmanrmInVM = runInLinuxVM (pcmanfm.overrideAttrs (old: {
     # goes out-of-memory with many cores
