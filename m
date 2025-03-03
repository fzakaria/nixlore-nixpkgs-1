From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switch-to-configuration-ng: increase dbus timeout to 10s
Date: Mon, 03 Mar 2025 09:20:28 +0000
Message-ID: <386654.patch.0444a03e80db@nixpkgs.nixlore.dev>
In-Reply-To: <386654@nixpkgs.nixlore.dev>
References: <386654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386654/commits/0444a03e80db8f8aa37b6a0abe61f64e0cd14d74
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In certain cases, systemd might take more than 5 seconds to reply
through dbus, causing the switch to appear to fail even though it
succeeded. This commit increases the timeout to 10 seconds, which should
make it more reliable. Additionally, the timeout for the login dbus was
also increased for consistency.

Fix #378535

(cherry picked from commit 5cc934707eb6e56c8a7f5356fcf6cf2447b7c5ca)
---
 pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
index d24b580e0984..fc31a92227e0 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
@@ -882,12 +882,12 @@ fn new_dbus_proxies<'a>(
         conn.with_proxy(
             "org.freedesktop.systemd1",
             "/org/freedesktop/systemd1",
-            Duration::from_millis(5000),
+            Duration::from_millis(10000),
         ),
         conn.with_proxy(
             "org.freedesktop.login1",
             "/org/freedesktop/login1",
-            Duration::from_millis(5000),
+            Duration::from_millis(10000),
         ),
     )
 }
