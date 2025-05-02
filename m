From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Fri, 02 May 2025 05:38:16 +0000
Message-ID: <329496.r2811098293@nixpkgs.nixlore.dev>
In-Reply-To: <329496@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#pullrequestreview-2811098293
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

After working through the various kinks in the module I have finally created a suite of tests for Lemurs, as well as found and fixed several issues with the module that I did not catch previously.

Here is the comparison of changes I have made: https://github.com/Stunkymonkey/nixpkgs/compare/nixos-lemurs-init...nullcubee:nixos/lemurs-tests

Direct link to the branch with the changes: https://github.com/nullcubee/nixpkgs/tree/nixos/lemurs-tests

I have included tests for both wayland and xorg, and each have have a test for using desktop files and a script.

A change that I would like to call attention to in particular is this, which more or less prevents lightdm from trying to take over as the display manager when the xserver is enabled due to how the module is set up:
```diff
diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 7c0de46a8cd2..d6454c1532a4 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -769,4 +769,5 @@ in
             || config.services.greetd.enable
             || config.services.displayManager.ly.enable
+            || config.services.displayManager.lemurs.enable
           );
       in
```

Unfortunately, I am still having some issues with xorg, it boots up fine but in the interactive test environment my mouse and keyboard input do not appear to be working. I'm not sure if that's a problem from the VM test environment but I suspect it might be related to some of the config as noted in one of my comments. (`xsetup.sh` maybe?)

I couldn't figure out a way for the machine to send the key combo that included "super" (meta/windows key) and "enter". I tried to use the `send_key` function but that didn't appear to work for me no matter what values I tried to use with it. I was wanting to use it in order to open a terminal and run a command similar to how the plain lemurs test works, but I couldn't get it to work, unfortunately. There's probably some workarounds I could do but I didn't think it was worth trying to hack around the modules just to test if lemurs was working.

Also, I think this should probably just get added to the Lemurs module:
```nix
services.seatd.enable = true;
```
