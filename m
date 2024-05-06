From: "Rob Pilling" <robpilling@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ebusd: fix argument passing, separate using an equals (`=`)
Date: Mon, 06 May 2024 09:47:15 +0000
Message-ID: <309517.patch.5458b62cf785@nixpkgs.nixlore.dev>
In-Reply-To: <309517@nixpkgs.nixlore.dev>
References: <309517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309517/commits/5458b62cf785f02ef25f5312da8f2ce172bafcf3
X-GitHub-Login: bobrippling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/home-automation/ebusd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/ebusd.nix b/nixos/modules/services/home-automation/ebusd.nix
index ac9ec06639c1..f5c5479e8eaf 100644
--- a/nixos/modules/services/home-automation/ebusd.nix
+++ b/nixos/modules/services/home-automation/ebusd.nix
@@ -138,7 +138,7 @@ in
       after = [ "network.target" ];
       serviceConfig = {
         ExecStart = let
-          args = cli.toGNUCommandLineShell { } (foldr (a: b: a // b) { } [
+          args = cli.toGNUCommandLineShell { optionValueSeparator = "="; } (foldr (a: b: a // b) { } [
             {
               inherit (cfg) device port configpath scanconfig readonly;
               foreground = true;
