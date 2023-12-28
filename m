From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Remove GTK2 from a typical plasma installation
Date: Thu, 28 Dec 2023 22:16:28 +0000
Message-ID: <270266.c1871546713@nixpkgs.nixlore.dev>
In-Reply-To: <270266@nixpkgs.nixlore.dev>
References: <270266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270266#issuecomment-1871546713
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since each pinentry flavour is a seperate output and doesn't inflate closure sizes, was the argument for its removal that the derivation had too many input build dependencies? It feels like maybe the module should reference the specific top-level attrs like `pkgs.pinentry-${pinentryFlavor}` and so on in that case. I'll note that `pkgs.pinentry-gtk2` already (and still) exists, but this PR breaks it. We could redefine that to be its own derivation or override instead in order to resolve both problems:

```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12103,7 +12103,9 @@ with pkgs;
 
   pinentry-curses = (lib.getOutput "curses" pinentry);
   pinentry-emacs = (lib.getOutput "emacs" pinentry);
-  pinentry-gtk2 = (lib.getOutput "gtk2" pinentry);
+  pinentry-gtk2 = pinentry.override {
+    enabledFlavors = [ "gtk2" ];
+  };
   pinentry-qt = (lib.getOutput "qt" pinentry);
   pinentry-gnome = (lib.getOutput "gnome3" pinentry);
 
diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
--- a/nixos/modules/programs/gnupg.nix
+++ b/nixos/modules/programs/gnupg.nix
@@ -66,7 +66,7 @@ in
     };
 
     agent.pinentryFlavor = mkOption {
-      type = types.nullOr (types.enum pkgs.pinentry.flavors);
+      type = types.nullOr (types.enum pkgs.pinentry.flavors ++ [ "gtk2" blah blah ]);
       example = "gnome3";
       default = defaultPinentryFlavor;
       defaultText = literalMD ''matching the configured desktop environment'';
@@ -103,7 +103,7 @@ in
   config = mkIf cfg.agent.enable {
     programs.gnupg.agent.settings = {
       pinentry-program = lib.mkIf (cfg.agent.pinentryFlavor != null)
-        "${pkgs.pinentry.${cfg.agent.pinentryFlavor}}/bin/pinentry";
+        "${pkgs.pinentry.${cfg.agent.pinentryFlavor} or pkgs."pinentry-${cfg.agent.pinentryFlavor}"}/bin/pinentry";
     };
 
     environment.etc."gnupg/gpg-agent.conf".source =
```

Since the `pinentryFlavor` option sources its values from `pinentry.flavors`, an overlay is required to override it and bring it back to an available option again:

```nix
final: prev: {
  pinentry = prev.pinentry.override {
    enabledFlavors = [ "gtk2" etc ];
  };
}
```

> the gtk2 pinentry flavor was the only one that handled both tty and graphical prompts correctly

This is a reason why I personally use it.
