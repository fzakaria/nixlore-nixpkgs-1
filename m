From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rtkit: mention pipewire in docstring
Date: Wed, 11 Dec 2024 19:52:51 +0000
Message-ID: <364332.patch.8f5b50fd5980@nixpkgs.nixlore.dev>
In-Reply-To: <364332@nixpkgs.nixlore.dev>
References: <364332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364332/commits/8f5b50fd5980f78fc5b84bdc8c9cd1889d16d0b0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know the reason for rtkit only getting enabled by
hardware.pulseaudio.enable and not services.pipewire.enable, as they
both use it to get real-time priority, but we can at least help users by
mentioning pipewire in the rtkit option.

(cherry picked from commit 886de305c86ced68290fb790a84cffe5f3fb5264)
---
 nixos/modules/security/rtkit.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/rtkit.nix b/nixos/modules/security/rtkit.nix
index ad8746808e85..7436be781df0 100644
--- a/nixos/modules/security/rtkit.nix
+++ b/nixos/modules/security/rtkit.nix
@@ -15,7 +15,7 @@ with lib;
       description = ''
         Whether to enable the RealtimeKit system service, which hands
         out realtime scheduling priority to user processes on
-        demand. For example, the PulseAudio server uses this to
+        demand. For example, PulseAudio and PipeWire use this to
         acquire realtime priority.
       '';
     };
