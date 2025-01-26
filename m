From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] mattermost: disable failing aarch64 tests
Date: Sun, 26 Jan 2025 00:33:05 +0000
Message-ID: <376838.patch.d66de8e4c916@nixpkgs.nixlore.dev>
In-Reply-To: <376838@nixpkgs.nixlore.dev>
References: <376838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376838/commits/d66de8e4c9161d513cc40eb6191dbaff4d5afb70
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These were added fairly recently, and apparently test that thumbnailing
an image exactly matches a reference image, which varies by arch.
---
 pkgs/by-name/ma/mattermost/tests.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ma/mattermost/tests.nix b/pkgs/by-name/ma/mattermost/tests.nix
index 0eaf1c8966a9..60cf915ad92f 100644
--- a/pkgs/by-name/ma/mattermost/tests.nix
+++ b/pkgs/by-name/ma/mattermost/tests.nix
@@ -146,6 +146,10 @@ mattermost.overrideAttrs (
       ++ optionals (!stdenv.hostPlatform.isx86_64) [
         # aarch64: invalid operating system or processor architecture
         "TestCanIUpgradeToE0"
+
+        # aarch64: thumbnail previews are nondeterministic
+        "TestUploadFiles/multipart_Happy_image_thumbnail"
+        "TestUploadFiles/simple_Happy_image_thumbnail"
       ];
 
     preCheck = ''
