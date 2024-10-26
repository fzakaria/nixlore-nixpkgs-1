From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gcsfuse: mark as broken on darwin
Date: Sat, 26 Oct 2024 08:03:14 +0000
Message-ID: <351360.patch.ca3eca77cd85@nixpkgs.nixlore.dev>
In-Reply-To: <351360@nixpkgs.nixlore.dev>
References: <351360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351360/commits/ca3eca77cd85bef71ada663bd8c27932eed71230
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcsfuse/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gc/gcsfuse/package.nix b/pkgs/by-name/gc/gcsfuse/package.nix
index bd9245ba36e8..315fc51a7a1b 100644
--- a/pkgs/by-name/gc/gcsfuse/package.nix
+++ b/pkgs/by-name/gc/gcsfuse/package.nix
@@ -1,6 +1,7 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
+, stdenv
 }:
 
 buildGoModule rec {
@@ -41,5 +42,7 @@ buildGoModule rec {
     changelog = "https://github.com/GoogleCloudPlatform/gcsfuse/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = [ ];
+    # internal/cache/file/downloader/job.go:386:77: undefined: syscall.O_DIRECT
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
