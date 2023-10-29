From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/wyoming/faster-whisper: pass device config to executable
Date: Sun, 29 Oct 2023 18:46:18 +0000
Message-ID: <264214.patch.4f971ebf3ca6@nixpkgs.nixlore.dev>
In-Reply-To: <264214@nixpkgs.nixlore.dev>
References: <264214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264214/commits/4f971ebf3ca68a419995fba30363a8f328bf9fba
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The device could previously be configured but wasn't wired up to do
anything meaningful and as such always defaulted to CPU.
---
 nixos/modules/services/audio/wyoming/faster-whisper.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/audio/wyoming/faster-whisper.nix b/nixos/modules/services/audio/wyoming/faster-whisper.nix
index 205e05f2ed17..f156e8314a95 100644
--- a/nixos/modules/services/audio/wyoming/faster-whisper.nix
+++ b/nixos/modules/services/audio/wyoming/faster-whisper.nix
@@ -138,6 +138,7 @@ in
               --data-dir $STATE_DIRECTORY \
               --download-dir $STATE_DIRECTORY \
               --uri ${options.uri} \
+              --device ${options.device} \
               --model ${options.model} \
               --language ${options.language} \
               --beam-size ${options.beamSize} ${options.extraArgs}
