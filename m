From: "Xandor Schiefer" <me@xandor.co.za>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox*: fix `nativeMessagingHosts`
Date: Mon, 11 Mar 2024 12:49:23 +0000
Message-ID: <294972.patch.0e5cf4abf462@nixpkgs.nixlore.dev>
In-Reply-To: <294972@nixpkgs.nixlore.dev>
References: <294972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294972/commits/0e5cf4abf46276cfbf3566c3fac4de4348c76965
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wrapFirefox` calls `lib.getBin` on each of the packages in
`nativeMessagingHosts`. I checked `plasma-browser-integration` and
`tridactyl-native`, they both don't have a `bin` output defined, nor any
other specific output, which IIRC means that everything that is built is
put in the default `out` output that a derivation normally gives you.
The native messenger files actually live in the `lib` directory.

What this means is that the wrapper script cannot find the native
messaging files in the packages because it's looking in the wrong
output.

By instead looking in the default output of the derivations, the native
messaging JSON files are found correctly.

Fixes https://github.com/NixOS/nixpkgs/issues/281710.
---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index a2b97577c8d3..17a35d006f63 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -70,7 +70,7 @@ let
             [pkg]
           else [];
 
-      allNativeMessagingHosts = builtins.map lib.getBin (
+      allNativeMessagingHosts =
         nativeMessagingHosts
           ++ deprecatedNativeMessagingHost "enableBrowserpass" browserpass
           ++ deprecatedNativeMessagingHost "enableBukubrow" bukubrow
@@ -82,8 +82,7 @@ let
           ++ deprecatedNativeMessagingHost "enableKeePassXC" keepassxc
           ++ (if extraNativeMessagingHosts != []
                 then lib.warn "The extraNativeMessagingHosts argument for the Firefox wrapper is deprecated, please use `nativeMessagingHosts`" extraNativeMessagingHosts
-                else [])
-       );
+                else []);
 
       libs =   lib.optionals stdenv.isLinux [ udev libva mesa libnotify xorg.libXScrnSaver cups pciutils ]
             ++ lib.optional pipewireSupport pipewire
