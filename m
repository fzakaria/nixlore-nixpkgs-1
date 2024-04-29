From: "ibizaman" <ibizapeanut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix faster-whisper trying to download model into root folder
Date: Mon, 29 Apr 2024 07:09:48 +0000
Message-ID: <307664.patch.b3441df51b4a@nixpkgs.nixlore.dev>
In-Reply-To: <307664@nixpkgs.nixlore.dev>
References: <307664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307664/commits/b3441df51b4a5cfe4b636470cc9e819bb7e6977f
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix inspired from this issue: https://github.com/rhasspy/wyoming-faster-whisper/issues/27
---
 .../modules/services/home-automation/wyoming/faster-whisper.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
index cbff3ab3e617..d0fca6a41c7b 100644
--- a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
+++ b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
@@ -119,6 +119,8 @@ in
         wantedBy = [
           "multi-user.target"
         ];
+        # https://github.com/rhasspy/wyoming-faster-whisper/issues/27
+        environment."HF_HUB_CACHE" = "/tmp";
         serviceConfig = {
           DynamicUser = true;
           User = "wyoming-faster-whisper";
