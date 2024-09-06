From: "Assistant" <assistant.moetron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twitch-chat-downloader: update client_id
Date: Fri, 06 Sep 2024 08:26:11 +0000
Message-ID: <340024.patch.c202a2eed770@nixpkgs.nixlore.dev>
In-Reply-To: <340024@nixpkgs.nixlore.dev>
References: <340024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340024/commits/c202a2eed770e1ec7962f080e59772a25f14f862
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fccd84a04522aaa8fa65b0a09395a498bd1ed11d)
---
 pkgs/applications/misc/twitch-chat-downloader/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/misc/twitch-chat-downloader/default.nix b/pkgs/applications/misc/twitch-chat-downloader/default.nix
index 922c925cbb0c..ffe1ddc9c220 100644
--- a/pkgs/applications/misc/twitch-chat-downloader/default.nix
+++ b/pkgs/applications/misc/twitch-chat-downloader/default.nix
@@ -20,6 +20,13 @@ buildPythonApplication rec {
     hash = "sha256-mV60ygrtQa9ZkJ2CImhAV59ckCJ7vJSA9cWkYE2xo1M=";
   };
 
+  postPatch = ''
+    # Update client ID for Twitch changes
+    # See: <https://github.com/TheDrHax/Twitch-Chat-Downloader/pull/16>
+    substituteInPlace tcd/example.settings.json \
+      --replace-fail jzkbprff40iqj646a697cyrvl0zt2m6 kd1unb4b3q4t58fwlpcbzcbnm76a8fp
+  '';
+
   propagatedBuildInputs = [
     iso8601
     progressbar2
