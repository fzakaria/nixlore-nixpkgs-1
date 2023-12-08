From: "Samuel Grayson" <sam@samgrayson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Fix betterbird
Date: Fri, 08 Dec 2023 20:25:12 +0000
Message-ID: <272985.patch.53e485c2ebe4@nixpkgs.nixlore.dev>
In-Reply-To: <272985@nixpkgs.nixlore.dev>
References: <272985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272985/commits/53e485c2ebe48aebf80d134491ceff7e4597f2a6
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/betterbird/default.nix        | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/betterbird/default.nix b/pkgs/applications/networking/mailreaders/betterbird/default.nix
index e172a644f6ad..52927b54112d 100644
--- a/pkgs/applications/networking/mailreaders/betterbird/default.nix
+++ b/pkgs/applications/networking/mailreaders/betterbird/default.nix
@@ -53,7 +53,8 @@ in ((buildMozillaMach {
     hash = "sha256-A3/D8D9e5PI9SUetKFUE0oDpJsThprIk1zUfZoxu1/A=";
   };
 
-  extraPostPatch = thunderbird-unwrapped.extraPostPatch or "" + /* bash */ ''
+  extraPostPatch =
+    thunderbird-unwrapped.extraPostPatch or "" + /* bash */ ''
     PATH=$PATH:${lib.makeBinPath [ git ]}
     patches=$(mktemp -d)
     for dir in branding bugs external features misc; do
@@ -106,15 +107,15 @@ in ((buildMozillaMach {
     maintainers = with maintainers; [ SuperSandro2000 ];
     inherit (thunderbird-unwrapped.meta) platforms badPlatforms broken license;
   };
-}).override (previous: {
+}).override {
   crashreporterSupport = false; # not supported
   geolocationSupport = false;
   webrtcSupport = false;
 
   pgoSupport = false; # console.warn: feeds: "downloadFeed: network connection unavailable"
   
-  icu73 = previous.passthru.icu73;
-})).overrideAttrs (oldAttrs: {
+  icu73 = thunderbird-unwrapped.passthru.icu73;
+}).overrideAttrs (oldAttrs: {
   postInstall = oldAttrs.postInstall or "" + ''
     mv $out/lib/thunderbird/* $out/lib/betterbird
     rmdir $out/lib/thunderbird/
