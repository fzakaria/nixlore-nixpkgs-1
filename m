From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild with --target-host hangs in github action environment
Date: Wed, 25 Oct 2023 01:04:20 +0000
Message-ID: <262686.c1778309890@nixpkgs.nixlore.dev>
In-Reply-To: <262686@nixpkgs.nixlore.dev>
References: <262686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262686#issuecomment-1778309890
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ValueError: invalid literal for int() with base 10: 'echo ${PIPESTATUS[0]}'

Investigating the test error:
```diff
diff --git a/nixos/tests/nixos-rebuild-install-bootloader.nix b/nixos/tests/nixos-rebuild-install-bootloader.nix
index 3ade90ea24a..d1a01887f20 100644
--- a/nixos/tests/nixos-rebuild-install-bootloader.nix
+++ b/nixos/tests/nixos-rebuild-install-bootloader.nix
@@ -55,12 +55,12 @@ import ./make-test-python.nix ({ pkgs, ... }: {
           "${configFile}",
           "/etc/nixos/configuration.nix",
       )
-      machine.succeed("nixos-rebuild switch")
+      machine.succeed("stty -a 1>&2; nixos-rebuild switch; stty -a 1>&2; stty -echo")

       # Need to run `nixos-rebuild` twice because the first run will install
       # GRUB anyway
       with subtest("Switch system again and install bootloader"):
-          result = machine.succeed("nixos-rebuild switch --install-bootloader")
+          result = machine.succeed("stty -a 1>&2; nixos-rebuild switch --install-bootloader; stty -a 1>&2; stty -echo")
           # install-grub2.pl messages
           assert "updating GRUB 2 menu..." in result
           assert "installing the GRUB 2 boot loader on /dev/vda..." in result
diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index 9e75db6d27b..cb616d3cf70 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -663,6 +663,7 @@ if [[ "$action" = switch || "$action" = boot || "$action" = test || "$action" =
         "--collect"
         "--no-ask-password"
         "--pty"
+        "--pipe"
         "--quiet"
         "--same-dir"
         "--service-type=exec"
```
Found the tty settings being changed.

Logs:
```
machine: must succeed: stty -a 1>&2; nixos-rebuild switch; stty -a 1>&2; stty -echo
machine # speed 38400 baud; rows 0; columns 0; line = 0;
machine # intr = ^C; quit = ^\; erase = ^?; kill = ^U; eof = ^D; eol = <undef>;
machine # eol2 = <undef>; swtch = <undef>; start = ^Q; stop = ^S; susp = ^Z; rprnt = ^R;
machine # werase = ^W; lnext = ^V; discard = ^O; min = 1; time = 0;
machine # -parenb -parodd -cmspar cs8 hupcl -cstopb cread -clocal -crtscts
machine # -ignbrk -brkint -ignpar -parmrk -inpck -istrip -inlcr -igncr -icrnl -ixon -ixoff
machine # -iuclc -ixany -imaxbel -iutf8
machine # -opost -olcuc -ocrnl onlcr -onocr -onlret -ofill -ofdel nl0 cr0 tab0 bs0 vt0 ff0
machine # -isig -icanon iexten -echo echoe echok -echonl -noflsh -xcase -tostop -echoprt
machine # echoctl echoke -flusho -extproc
machine # building Nix...
machine # building the system configuration...
...
machine # [  207.571327] systemd[1]: nixos-rebuild-switch-to-configuration.service: Deactivated successfully.
machine # speed 38400 baud; rows 0; columns 0; line = 0;
machine # intr = ^C; quit = ^\; erase = ^?; kill = ^U; eof = ^D; eol = <undef>;
machine # eol2 = <undef>; swtch = <undef>; start = ^Q; stop = ^S; susp = ^Z; rprnt = ^R;
machine # werase = ^W; lnext = ^V; discard = ^O; min = 1; time = 0;
machine # -parenb -parodd -cmspar cs8 hupcl -cstopb cread -clocal -crtscts
machine # -ignbrk -brkint -ignpar -parmrk -inpck -istrip -inlcr -igncr icrnl -ixon -ixoff
machine # -iuclc -ixany imaxbel iutf8
machine # opost -olcuc -ocrnl onlcr -onocr -onlret -ofill -ofdel nl0 cr0 tab0 bs0 vt0 ff0
machine # isig icanon iexten echo echoe echok -echonl -noflsh -xcase -tostop echoprt
machine # echoctl echoke -flusho -extproc
(finished: must succeed: stty -a 1>&2; nixos-rebuild switch --install-bootloader; stty -a 1>&2; stty -echo, in 12.53 seconds)
Test "Switch system again and install bootloader" failed with error: ""
cleanup
kill machine (pid 8)
machine # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/bin/python3.>
(finished: cleanup, in 0.17 seconds)
kill vlan (pid 7)
```
Logs diff:
```diff
--- old 2023-10-25 08:59:07.693220929 +0800
+++ new 2023-10-25 08:59:05.455250752 +0800
@@ -3,8 +3,8 @@
 machine # eol2 = <undef>; swtch = <undef>; start = ^Q; stop = ^S; susp = ^Z; rprnt = ^R;
 machine # werase = ^W; lnext = ^V; discard = ^O; min = 1; time = 0;
 machine # -parenb -parodd -cmspar cs8 hupcl -cstopb cread -clocal -crtscts
-machine # -ignbrk -brkint -ignpar -parmrk -inpck -istrip -inlcr -igncr -icrnl -ixon -ixoff
-machine # -iuclc -ixany -imaxbel -iutf8
-machine # -opost -olcuc -ocrnl onlcr -onocr -onlret -ofill -ofdel nl0 cr0 tab0 bs0 vt0 ff0
-machine # -isig -icanon iexten -echo echoe echok -echonl -noflsh -xcase -tostop -echoprt
+machine # -ignbrk -brkint -ignpar -parmrk -inpck -istrip -inlcr -igncr icrnl -ixon -ixoff
+machine # -iuclc -ixany imaxbel iutf8
+machine # opost -olcuc -ocrnl onlcr -onocr -onlret -ofill -ofdel nl0 cr0 tab0 bs0 vt0 ff0
+machine # isig icanon iexten echo echoe echok -echonl -noflsh -xcase -tostop echoprt
 machine # echoctl echoke -flusho -extproc
```
I'll try to restore the settings and see if the test could pass.
