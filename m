From: "nafiz1001" <nafiz1001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmalltalk-vm: 202206021410 -> 202312181441
Date: Sat, 10 Feb 2024 20:36:16 +0000
Message-ID: <286421.c1937114984@nixpkgs.nixlore.dev>
In-Reply-To: <286421@nixpkgs.nixlore.dev>
References: <286421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286421#issuecomment-1937114984
X-GitHub-Login: nafiz1001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to import this module from "github:jbaum98/nixpkgs/opensmalltalk-vm-update" into my NixOS 23.11 config but I got this error
```
./libvm-display-X11.so: file not recognized: file format not recognized
collect2: error: ld returned 1 exit status
make[1]: *** [Makefile:186: XDisplayControlPlugin.la] Error 1
make: *** [Makefile:581: XDisplayControlPlugin.la] Error 2
make: *** Waiting for unfinished jobs....
```
My flake.nix modification
```diff
modified   flake.nix
@@ -23,6 +23,8 @@
       url = "github:hyprwm/contrib";
       inputs.nixpkgs.follows = "nixpkgs";
     };
+
+    nixpkgs-opensmalltalk-vm-update.url = "github:jbaum98/nixpkgs/opensmalltalk-vm-update";
   };
 
   outputs = inputs@{ nixpkgs, home-manager, darwin, home-manager-darwin
@@ -38,7 +40,7 @@
         system = "x86_64-linux";
         specialArgs = {
           inputs = {
-            inherit (inputs) nixpkgs hyprland hyprland-contrib;
+            inherit (inputs) nixpkgs hyprland hyprland-contrib nixpkgs-opensmalltalk-vm-update;
           };
           inherit username homeDirectory;
         };
```
my module for opensmalltalk-vm
```nix
{ config, lib, inputs, ... }:
let
  cfg = config.nafiz1001.cuis-smalltalk;
  pkgs = inputs.nixpkgs-opensmalltalk-vm-update.legacyPackages.x86_64-linux;
in
{
  options.nafiz1001.cuis-smalltalk = {
    enable = lib.mkEnableOption "Cuis Smalltalk";
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      opensmalltalk-vm.squeak-cog-spur
    ];

    security.pam.loginLimits = [
      {
        domain = "*";
        type = "hard";
        item = "rtprio";
        value = "2";
      }
      {
        domain = "*";
        type = "soft";
        item = "rtprio";
        value = "2";
      }
    ];

    environment.sessionVariables = {
      SQUEAK_DISPLAY_PER_MONITOR_SCALE = "1";
    };
  };
}
```

Never mind, it built successfully when I tested through repl
```
nix-repl> :lf github:jbaum98/nixpkgs/opensmalltalk-vm-update
:lf github:jbaum98/nixpkgs/opensmalltalk-vm-update
Added 15 variables.

nix-repl> :b legacyPackages.x86_64-linux.opensmalltalk-vm.squeak-cog-spur
:b legacyPackages.x86_64-linux.opensmalltalk-vm.squeak-cog-spur

This derivation produced the following outputs:
  out -> /nix/store/x3iggyinvxgh1id9i0xfrv07h8skw7p6-opensmalltalk-vm-linux64x64-squeak-cog-spur-202312181441
```
I was also able to perform a NixOS switch succesfully after that, and I was able to run the vm with the Cuis-Smalltalk image. So I guess that counts as a success?
