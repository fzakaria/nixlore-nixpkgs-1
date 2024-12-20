From: "Jean-Baptiste Giraudeau" <jb@giraudeau.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/tts: fix handling of extraArgs
Date: Fri, 20 Dec 2024 09:46:16 +0000
Message-ID: <366756.patch.7ebb6132f490@nixpkgs.nixlore.dev>
In-Reply-To: <366756@nixpkgs.nixlore.dev>
References: <366756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366756/commits/7ebb6132f4903cce7ecc19f0c13092f08acda2d5
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/tts.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/audio/tts.nix b/nixos/modules/services/audio/tts.nix
index 590bdab2f40a..554256e6d246 100644
--- a/nixos/modules/services/audio/tts.nix
+++ b/nixos/modules/services/audio/tts.nix
@@ -123,10 +123,10 @@ in
             User = "tts";
             StateDirectory = "tts";
             ExecStart =
-              "${pkgs.tts}/bin/tts-server --port ${toString options.port}"
-              + optionalString (options.model != null) " --model_name ${options.model}"
-              + optionalString (options.useCuda) " --use_cuda"
-              + (concatMapStringsSep " " escapeShellArgs options.extraArgs);
+              "${pkgs.tts}/bin/tts-server --port ${toString options.port} "
+              + optionalString (options.model != null) "--model_name ${options.model} "
+              + optionalString (options.useCuda) "--use_cuda "
+              + (escapeShellArgs options.extraArgs);
             CapabilityBoundingSet = "";
             DeviceAllow =
               if options.useCuda then
