From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/activation: log output from pre-switch checks on stderr
Date: Thu, 23 Jan 2025 00:49:36 +0000
Message-ID: <375961.patch.73f3fe4839a0@nixpkgs.nixlore.dev>
In-Reply-To: <375961@nixpkgs.nixlore.dev>
References: <375961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375961/commits/73f3fe4839a09cb95c0b27ecaa12030e37b96a07
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/pre-switch-check.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/activation/pre-switch-check.nix b/nixos/modules/system/activation/pre-switch-check.nix
index 60ccd448d155..e8640a0db3f2 100644
--- a/nixos/modules/system/activation/pre-switch-check.nix
+++ b/nixos/modules/system/activation/pre-switch-check.nix
@@ -10,8 +10,8 @@ let
       # pre-switch check ${name}
       if ! (
         ${text}
-      ); then
-        echo "Pre-switch check '${name}' failed"
+      ) >&2 ; then
+        echo "Pre-switch check '${name}' failed" >&2
         exit 1
       fi
     '') config.system.preSwitchChecks
