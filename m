From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] simutrans: add patch for miniupnpc 2.2.8
Date: Wed, 01 May 2024 23:52:07 +0000
Message-ID: <308395.patch.d0f6b7136575@nixpkgs.nixlore.dev>
In-Reply-To: <308395@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395/commits/d0f6b7136575451bbc1f93d8d92b6fc14614d1ba
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simutrans/miniupnpc.patch | 30 +++++++++++++++++++++++
 pkgs/by-name/si/simutrans/package.nix     | 12 ++++++++-
 2 files changed, 41 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/si/simutrans/miniupnpc.patch

diff --git a/pkgs/by-name/si/simutrans/miniupnpc.patch b/pkgs/by-name/si/simutrans/miniupnpc.patch
new file mode 100644
index 000000000000..f20762df91a1
--- /dev/null
+++ b/pkgs/by-name/si/simutrans/miniupnpc.patch
@@ -0,0 +1,30 @@
+--- a/src/simutrans/network/network.cc    (revision 11272)
++++ b/src/simutrans/network/network.cc    (revision 11273)
+@@ -981,7 +981,12 @@
+ 		struct UPNPUrls urls;
+ 		struct IGDdatas data;
+ 
++#if MINIUPNPC_API_VERSION <= 17
+ 		UPNP_GetValidIGD( devlist, &urls, &data, lanaddr, sizeof(lanaddr) );
++#else
++       char wanaddr[64] = "uset";
++       UPNP_GetValidIGD(devlist, &urls, &data, lanaddr, sizeof(lanaddr), wanaddr, sizeof(lanaddr));
++#endif
+ 		// we must know our IP address first
+ 		if(  UPNP_GetExternalIPAddress(urls.controlURL, data.first.servicetype, externalIPAddress) ==  UPNPCOMMAND_SUCCESS  ) {
+ 			// this is our ID (at least the routes tells us this)
+@@ -1040,7 +1045,13 @@
+ 		struct UPNPUrls urls;
+ 		struct IGDdatas data;
+ 
+-		UPNP_GetValidIGD( devlist, &urls, &data, lanaddr, sizeof(lanaddr) );
++#if MINIUPNPC_API_VERSION <= 17
++       UPNP_GetValidIGD(devlist, &urls, &data, lanaddr, sizeof(lanaddr));
++#else
++       char wanaddr[64] = "uset";
++       UPNP_GetValidIGD(devlist, &urls, &data, lanaddr, sizeof(lanaddr), wanaddr, sizeof(lanaddr));
++#endif
++
+ 		// we must know our IP address first
+ 		if(  UPNP_GetExternalIPAddress(urls.controlURL, data.first.servicetype, externalIPAddress) ==  UPNPCOMMAND_SUCCESS  ) {
+ 			// this is our ID (at least the routes tells us this)
diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
index 6ab7a02ab9a8..5a7d00cc474a 100644
--- a/pkgs/by-name/si/simutrans/package.nix
+++ b/pkgs/by-name/si/simutrans/package.nix
@@ -329,8 +329,18 @@ let
       ./r11178.patch
       # The fixed implementation of check_and_set_dir() still has a bug where it doesn't allow nonexistent directories.
       # We need this so that the overridden directories can be created on startup.
-      # That can be worked around with `mkdir` in the wrapper but it's better to fix at the srouce.
+      # That can be worked around with `mkdir` in the wrapper but it's better to fix at the source.
       ./r11204.patch
+      # This is a part of r11273, but not the full patch, since the same revision contains changes unrelated to UPNP.
+      # It's necessary because miniupnpc had breaking changes.
+      # See also:
+      # - https://github.com/NixOS/nixpkgs/pull/325273
+      # - https://github.com/miniupnp/miniupnp/issues/758
+      # - https://github.com/NixOS/nixpkgs/pull/326402
+      # Additionally, the patch does not apply cleanly as-is due to whitespace differences.
+      # So, this patch has first been applied `patch -p1 --ignore-whitespace < miniupnpc.patch`.
+      # Then, i took the `diff --unified` of the result and got a visually identical patch.
+      ./miniupnpc.patch
     ];
 
     nativeBuildInputs = [ pkg-config ];
