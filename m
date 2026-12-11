From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docling-serve: fix wrong reference to cudaSupport
Date: Fri, 11 Dec 2026 12:57:29 +0000
Message-ID: <600786.patch.18a9857eedac@nixpkgs.nixlore.dev>
In-Reply-To: <600786@nixpkgs.nixlore.dev>
References: <600786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600786/commits/18a9857eedac8ca634fb216df0f8931ae4ab27ca
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced in https://github.com/NixOS/nixpkgs/pull/592139
---
 nixos/modules/services/misc/docling-serve.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/docling-serve.nix b/nixos/modules/services/misc/docling-serve.nix
index 8f4971522697..44062fbdaacc 100644
--- a/nixos/modules/services/misc/docling-serve.nix
+++ b/nixos/modules/services/misc/docling-serve.nix
@@ -101,7 +101,7 @@ in
         PrivateTmp = true;
         DynamicUser = true;
         DevicePolicy = "closed";
-        DeviceAllow = lib.optionals config.cudaSupport [
+        DeviceAllow = lib.optionals config.nixpkgs.config.cudaSupport [
           "char-nvidia rw"
           "char-nvidia-uvm rw"
           "char-nvidia-frontend rw"
