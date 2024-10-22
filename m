From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] thunderbird: enable darwin builds
Date: Tue, 22 Oct 2024 01:42:07 +0000
Message-ID: <350384.patch.d72d4fa107a0@nixpkgs.nixlore.dev>
In-Reply-To: <350384@nixpkgs.nixlore.dev>
References: <350384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350384/commits/d72d4fa107a04cd708a9a819a4863046bc52d785
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/mailreaders/thunderbird/packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
index 25f78dbd3dcb..846efdb0542a 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
@@ -38,7 +38,6 @@ let
       mainProgram = "thunderbird";
       maintainers = with maintainers; [ lovesegfault pierron vcunat ];
       platforms = platforms.unix;
-      badPlatforms = platforms.darwin;
       broken = stdenv.buildPlatform.is32bit; # since Firefox 60, build on 32-bit platforms fails with "out of memory".
                                              # not in `badPlatforms` because cross-compilation on 64-bit machine might work.
       license = licenses.mpl20;
