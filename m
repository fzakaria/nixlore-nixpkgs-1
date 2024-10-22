From: "universish" <universish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: I cannot run auth.appimage in NixOS. error while loading shared libraries: libepoxy.so.0
Date: Tue, 22 Oct 2024 01:13:11 +0000
Message-ID: <350383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350383
X-GitHub-Login: universish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I followed the steps in the manual to run appimage in NixOS. manual URL:
https://nixos.org/manual/nixos/stable/#sec-custom-packages-prebuilt
I installed the appimage-run package:
`nix-env -iA nixos.appimage-run`
I added `appimage-run` to `environment.systemPackages` in `/etc/nixos/configuration.nix`.
```
  environment.systemPackages = with pkgs; [
  # vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
  wget
  brave
  flatpak
  appimage-run
  # firefox
  # xterm
  ];
```
I ran the run command:
`appimage-run auth.appimage`
 did not work:
```
[macellan@nixos:~/AppImages]$ appimage-run auth.appimage
auth.appimage installed in /home/macellan/.cache/appimage-run/c63ff9be219beeb3b140329a8306c55ae5108937a008796c8ad00e3f6a77c0a9
./ente_auth: error while loading shared libraries: libepoxy.so.0: cannot open shared object file: No such file or directory
```
I tried chatgpt's advice,The libb library was missing, I installed it, tried again, it didn't work.
`nix-env -iA nixos.libepoxy`
```
[macellan@nixos:~/AppImages]$ nix-shell -p libepoxy --run './auth.appimage'
/nix/store/si9c1ncjikjq2hl5m8i6dzrfznmsz7g5-binutils-wrapper-2.41/nix-support/setup-hook: 134. satır: export: `RANLİB=ranlib': geçerli bir tanımlayıcı değil
```
```
[macellan@nixos:~/AppImages]$ nix-shell -p libepoxy --run "appimage-run ./auth.appimage"
/nix/store/si9c1ncjikjq2hl5m8i6dzrfznmsz7g5-binutils-wrapper-2.41/nix-support/setup-hook: 134. satır: export: `RANLİB=ranlib': geçerli bir tanımlayıcı değil

```
I installed patchelf with chatgpt's suggestion:
`nix-env -iA nixos.patchelf`

I added `appimage-run` to `environment.systemPackages` in `/etc/nixos/configuration.nix`.
```
  environment.systemPackages = with pkgs; [
  # vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
  wget
  brave
  flatpak
  appimage-run
  patchelf
  # firefox
  # xterm
  ];
```
I added the library manually with chatgpt's suggestion:
`patchelf --set-soname libepoxy.so.0 /home/macellan/.cache/appimage-run/c63ff9be219beeb3b140329a8306c55ae5108937a008796c8ad00e3f6a77c0a9
`
it didn't work.

I tried again and again. It didn't work:
```
[macellan@nixos:~/AppImages]$ appimage-run auth.appimage
Uncompress auth.appimage of type 02 @ offset 197824
[=====================================================/] 8595/8595 100%
auth.appimage is now installed in /home/macellan/.cache/appimage-run/c45d342243c9660370567e63896b5ef8de913fa1a2359485a8cdc81d2e3e2072
./ente_auth: error while loading shared libraries: libepoxy.so.0: cannot open shared object file: No such file or directory

[macellan@nixos:~/AppImages]$ appimage-run auth.appimage
auth.appimage installed in /home/macellan/.cache/appimage-run/c45d342243c9660370567e63896b5ef8de913fa1a2359485a8cdc81d2e3e2072
./ente_auth: error while loading shared libraries: libepoxy.so.0: cannot open shared object file: No such file or directory

[macellan@nixos:~/AppImages]$ nix-shell -p "libepoxy" --run "./auth.appimage"
/nix/store/si9c1ncjikjq2hl5m8i6dzrfznmsz7g5-binutils-wrapper-2.41/nix-support/setup-hook: 134. satır: export: `RANLİB=ranlib': geçerli bir tanımlayıcı değil

[macellan@nixos:~/AppImages]$ nix-env -q libepoxy
libepoxy-1.5.10
```
I installed libGL and libGLU as suggested by chatgpt. I tried again. it didn't work.
```
[macellan@nixos:~/AppImages]$ nix-env -iA nixos.libGL
installing 'libGL-1.7.0'
building '/nix/store/niy66cqd80fl9ar2vm9mjhv0jj6b09na-user-environment.drv'...
warning: skipping dangling symlink '/nix/store/ws3c3hnb7dwccdx0dlc1a500ikf9p3r6-user-environment/share/doc/mullvad-browser'

[macellan@nixos:~/AppImages]$ nix-env -iA nixos.libGLU
installing 'glu-9.0.3'
this path will be fetched (0.00 MiB download, 0.02 MiB unpacked):
  /nix/store/vihzi02z10122m5f2i9hj41a11pn00px-glu-9.0.3-dev
copying path '/nix/store/vihzi02z10122m5f2i9hj41a11pn00px-glu-9.0.3-dev' from 'https://cache.nixos.org'...
building '/nix/store/6mrjwnrld7qs6jr33qr9j970yqmbbhxp-user-environment.drv'...
warning: skipping dangling symlink '/nix/store/ba9svbxd0yn9qfxw07d4miips1hy8cx1-user-environment/share/doc/mullvad-browser'

```
```
[macellan@nixos:~/AppImages]$ appimage-run ./auth.appimage
auth.appimage installed in /home/macellan/.cache/appimage-run/c45d342243c9660370567e63896b5ef8de913fa1a2359485a8cdc81d2e3e2072
./ente_auth: error while loading shared libraries: libepoxy.so.0: cannot open shared object file: No such file or directory

[macellan@nixos:~/AppImages]$ appimage-run auth.appimage
auth.appimage installed in /home/macellan/.cache/appimage-run/c45d342243c9660370567e63896b5ef8de913fa1a2359485a8cdc81d2e3e2072
./ente_auth: error while loading shared libraries: libepoxy.so.0: cannot open shared object file: No such file or directory

[macellan@nixos:~/AppImages]$ patchelf --set-rpath /run/current-system/sw/lib ./auth.appimage

```
I tried to run libGL with libGLU as suggested by chatgpt. didn't work:
```
[macellan@nixos:~/AppImages]$ nix-shell -p "libepoxy libGL libGLU" --run "./auth.appimage"
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/wj4ccm5vjbk9g7incrj9innmgzapxv2g-nixos-24.05/nixos/pkgs/stdenv/generic/make-derivation.nix:333:7

       … while evaluating attribute 'buildInputs' of derivation 'shell'

         at /nix/store/wj4ccm5vjbk9g7incrj9innmgzapxv2g-nixos-24.05/nixos/pkgs/stdenv/generic/make-derivation.nix:380:7:

          379|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          380|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          381|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       error: attempt to call something which is not a function but a set

       at «string»:1:107:

            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (libepoxy libGL libGLU) ]; } ""
             |                                                                                                           ^

```
I tried to run it by setting the environment variable LD_LIBRARY_PATH as suggested by chatgpt. it didn't work:
```
[macellan@nixos:~/AppImages]$ LD_LIBRARY_PATH=/run/current-system/sw/lib ./auth.appimage
Could not start dynamically linked executable: ./auth.appimage
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld

```
```
[macellan@nixos:~/AppImages]$ appimage-run auth.appimage
auth.appimage installed in /home/macellan/.cache/appimage-run/c45d342243c9660370567e63896b5ef8de913fa1a2359485a8cdc81d2e3e2072
./ente_auth: error while loading shared libraries: libepoxy.so.0: cannot open shared object file: No such file or directory
```
but zen-browser.appimage worked.:
```
[macellan@nixos:~/AppImages]$ appimage-run zen_browser.appimage 
Uncompress zen_browser.appimage of type 02 @ offset 692624
[=====================================================/] 2300/2300 100%
zen_browser.appimage is now installed in /home/macellan/.cache/appimage-run/88129b3a02d0a75fa007cd2e3a4e778e5c6ab7281ffcfeb1d817e60e08470cf4
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: RenderCompositorSWGL failed mapping default framebuffer, no dt (t=40.1552) [GFX1-]: RenderCompositorSWGL failed mapping default framebuffer, no dt
```
I installed gear lever from flathub. then I shortcut the `auth.appimage` file and `chmod +x auth.appimage` it through this program. i clicked the shortcut, it didn't work. then i changed the content of the shortcut file `auth.desktop`. i changed
`Exec=/home/macellan/AppImages/auth. appimage ente_auth %u`
 to
`Exec=appimage-run /home/macellan/AppImages/auth.appimage ente_auth %u`
and saved it. then entered the command `chmod +x auth.desktop`. then tried to run it, shortcut was not created, didn't work. clicked on the shortcut, didn't work.
I changed `Exec=appimage-run .....` in the zen-browser.desktop file of the zen-browser shortcut I created with gear lever. I clicked on the shortcut. zen-browser didn't work either. whereas appimage-run worked with the `zen-browser.appimage` command.
finally I ran console in `auth.appimage` directory. followed by `chmod +x auth.appimage`: `./auth.appimage` and again it didn't work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350383
