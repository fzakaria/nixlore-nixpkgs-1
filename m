From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/common-config: enable more led triggers
Date: Wed, 29 Jan 2025 10:04:47 +0000
Message-ID: <377715.patch.ad0382cc77db@nixpkgs.nixlore.dev>
In-Reply-To: <377715@nixpkgs.nixlore.dev>
References: <377715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377715/commits/ad0382cc77dbef0c01e280f173469fd5e4a44bf3
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable additional builtin led triggers which are not enabled since they
are of type "bool" instead of "tristate".
Basically every other distro enables these, see [1].

[1]: https://oracle.github.io/kconfigs/?config=UTS_RELEASE&config=LEDS_TRIGGER_CPU&config=LEDS_TRIGGER_PANIC&config=LEDS_TRIGGER_DISK&config=LEDS_TRIGGER_MTD
---
 pkgs/os-specific/linux/kernel/common-config.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 4c9e256a8dcb..80880fb27bf6 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1332,6 +1332,12 @@ let
         # Enable generic kernel watch queues
         # See https://docs.kernel.org/core-api/watch_queue.html
         WATCH_QUEUE = whenAtLeast "5.8" yes;
+
+        # Enable additional led triggers
+        LEDS_TRIGGER_CPU = yes;
+        LEDS_TRIGGER_PANIC = yes;
+        LEDS_TRIGGER_DISK = yes;
+        LEDS_TRIGGER_MTD = yes;
       }
       //
         lib.optionalAttrs
