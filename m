From: "teto sse" <doctor-fakeemail@novadiscovery.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] local-ai: add shellHook
Date: Fri, 05 Apr 2024 11:05:16 +0000
Message-ID: <301807.patch.e72bda0cc47a@nixpkgs.nixlore.dev>
In-Reply-To: <301807@nixpkgs.nixlore.dev>
References: <301807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301807/commits/e72bda0cc47a9cfa20814ebc5cf6166d487d7766
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/local-ai/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/lo/local-ai/package.nix b/pkgs/by-name/lo/local-ai/package.nix
index 5e282d638089..7743d3ccb85b 100644
--- a/pkgs/by-name/lo/local-ai/package.nix
+++ b/pkgs/by-name/lo/local-ai/package.nix
@@ -479,6 +479,10 @@ let
       --prefix PATH : "${ffmpeg}/bin"
     '';
 
+    shellHook = ''
+      export GRPC_BACKENDS=${llama-cpp-grpc}
+    '';
+
     passthru.local-packages = {
       inherit
         go-tiny-dream go-rwkv go-bert go-llama-ggml gpt4all go-piper
