From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: backport litterrobot tests fix
Date: Mon, 06 Nov 2023 14:27:46 +0000
Message-ID: <265858.patch.a1977eebaad5@nixpkgs.nixlore.dev>
In-Reply-To: <265858@nixpkgs.nixlore.dev>
References: <265858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265858/commits/a1977eebaad503e564db3b3f28d0810a2eee466f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The litterrobot tests broke when DST changed, so now they've pinned the
date and the tests should keep working.
---
 pkgs/servers/home-assistant/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index ec3c6abb2158..3fb3e244928c 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -3,6 +3,7 @@
 , callPackage
 , fetchFromGitHub
 , fetchPypi
+, fetchpatch
 , python311
 , substituteAll
 , ffmpeg-headless
@@ -399,6 +400,13 @@ in python.pkgs.buildPythonApplication rec {
       src = ./patches/ffmpeg-path.patch;
       ffmpeg = "${lib.getBin ffmpeg-headless}/bin/ffmpeg";
     })
+    (fetchpatch {
+      # freeze time in litterrobot tests
+      # https://github.com/home-assistant/core/pull/103444
+      name = "home-assistant-litterrobot-freeze-test-time.patch";
+      url = "https://github.com/home-assistant/core/commit/806205952ff863e2cf1875be406ea0254be5f13a.patch";
+      hash = "sha256-OVbmJWy275nYWrif9awAGIYlgZqrRPcYBhB0Vil8rmk=";
+    })
   ];
 
   postPatch = let
