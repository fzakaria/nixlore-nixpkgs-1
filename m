From: "Bas Nijholt" <basnijholt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wyoming-faster-whisper: fix typo in assertion
Date: Sat, 28 Jun 2025 16:56:09 +0000
Message-ID: <420794.patch.06acce89f10f@nixpkgs.nixlore.dev>
In-Reply-To: <420794@nixpkgs.nixlore.dev>
References: <420794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420794/commits/06acce89f10fb0d9c025b6fb6040616d9cc35d57
X-GitHub-Login: basnijholt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes typo in assertion: `initialPromt` -> `initialPrompt`

This typo causes the module to fail with:

```
error: A definition for option `assertions' is not of type `list of unspecified value'. Definition values:
- In `/nix/store/.../nixos/modules/services/home-automation/wyoming/faster-whisper.nix': <function>
```

The typo was introduced in the v2.5.0 update.​​​​​​​​​​​​​​​​
---
 .../modules/services/home-automation/wyoming/faster-whisper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
index 95f9f127485d..7c52cafac33a 100644
--- a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
+++ b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
@@ -282,7 +282,7 @@ in
     mkIf (cfg.servers != { }) {
       assertions = mapAttrsToList (
         server: options: {
-          assertion = options.useTransformers -> options.initialPromt == null;
+          assertion = options.useTransformers -> options.initialPrompt == null;
           message = "wyoming-faster-whisper/${server}: Transformer models (`useTransformers`) do not currently support an `initialPrompt`.";
         }
       );
