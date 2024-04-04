From: "Raj" <raj.magesh@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ollama: allow default environment variables to be overriden
Date: Thu, 04 Apr 2024 06:48:48 +0000
Message-ID: <301461.patch.2dc666de3eaa@nixpkgs.nixlore.dev>
In-Reply-To: <301461@nixpkgs.nixlore.dev>
References: <301461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301461/commits/2dc666de3eaa8c17222d8e579152b6d9b1be6a10
X-GitHub-Login: raj-magesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/ollama.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
index 7a5661510e25..543a54fb0b09 100644
--- a/nixos/modules/services/misc/ollama.nix
+++ b/nixos/modules/services/misc/ollama.nix
@@ -57,11 +57,11 @@ in
       description = "Server for local large language models";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
-      environment = cfg.environmentVariables // {
+      environment = {
         HOME = "%S/ollama";
         OLLAMA_MODELS = "%S/ollama/models";
         OLLAMA_HOST = cfg.listenAddress;
-      };
+      } // cfg.environmentVariables;
       serviceConfig = {
         ExecStart = "${lib.getExe ollamaPackage} serve";
         WorkingDirectory = "%S/ollama";
