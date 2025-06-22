From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-25.05] signal-desktop.webrtc: use gn_2233 to unbreak
Date: Sun, 22 Jun 2025 18:53:26 +0000
Message-ID: <419048.rc2160430699@nixpkgs.nixlore.dev>
In-Reply-To: <419048.r2948271564@nixpkgs.nixlore.dev>
References: <419048@nixpkgs.nixlore.dev> <419048.r2948271564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419048#discussion_r2160430699
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/webrtc.nix b/pkgs/by-name/si/signal-desktop/webrtc.nix
> @@ -2,7 +2,7 @@
>    stdenv,
>    lib,
>    ninja,
> -  gn,
> +  gn_2233,

Consider reverting this and instead override `gn` in the `callPackage` of  `pkgs/by-name/si/signal-desktop/package.nix`.

Both approaches are actively breaking the override pattern[^1] we agreed upon in nixpkgs years ago.
But breaking it in `package.nix` is breaking it less, so to speak, if that makes sense.

It is also closer to what you are already doing with other dependencies like `nodejs`, `pnpm` and `electron`:

```diff
diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index d1f4b750ec25..1dd3a017068c 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -4,6 +4,7 @@
   nodejs_22,
   pnpm_10,
   electron_36,
+  gn_2233,
   python3,
   makeWrapper,
   callPackage,
@@ -20,11 +21,12 @@ let
   nodejs = nodejs_22;
   pnpm = pnpm_10.override { inherit nodejs; };
   electron = electron_36;
+  gn = gn_2233;
 
   libsignal-node = callPackage ./libsignal-node.nix { inherit nodejs; };
   signal-sqlcipher = callPackage ./signal-sqlcipher.nix { inherit pnpm nodejs; };
 
-  webrtc = callPackage ./webrtc.nix { };
+  webrtc = callPackage ./webrtc.nix { inherit gn; };
   ringrtc = callPackage ./ringrtc.nix { inherit webrtc; };
 
   # Noto Color Emoji PNG files for emoji replacement; see below.
diff --git a/pkgs/by-name/si/signal-desktop/webrtc.nix b/pkgs/by-name/si/signal-desktop/webrtc.nix
index 86ddb48866c7..26c387438f6b 100644
--- a/pkgs/by-name/si/signal-desktop/webrtc.nix
+++ b/pkgs/by-name/si/signal-desktop/webrtc.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   ninja,
-  gn_2233,
+  gn,
   python3,
   pkg-config,
   glib,
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   sourceRoot = "src";
 
   nativeBuildInputs = [
-    gn_2233
+    gn
     ninja
     (writeShellScriptBin "vpython3" ''
       exec python3 "$@"
```

[^1]: https://github.com/NixOS/nixpkgs/blob/9f7c0e8a7ed63aaf9c4d107b2711ad3a305694f1/pkgs/by-name/README.md#changing-implicit-attribute-defaults
