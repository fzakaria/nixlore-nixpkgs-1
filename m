From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/home-assistant: allow amshan to access serial ports
Date: Mon, 13 Jan 2025 17:01:13 +0000
Message-ID: <373501.patch.155c78d8bbf2@nixpkgs.nixlore.dev>
In-Reply-To: <373501@nixpkgs.nixlore.dev>
References: <373501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373501/commits/155c78d8bbf24c98d7278293c0dd3c153ae356fe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Separate it from the first part of the list, because that part is
updated mechanically.

(cherry picked from commit bbcb27714f0871129156aae99dd427da97604b30)
---
 nixos/modules/services/home-automation/home-assistant.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index d5af0bcd5e91..7407ad95b6ba 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -653,6 +653,9 @@ in {
           "zha"
           "zwave"
           "zwave_js"
+
+          # Custom components, maintained manually.
+          "amshan"
         ];
       in {
         ExecStart = "${package}/bin/hass --config '${cfg.configDir}'";
