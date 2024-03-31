From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes on launch
Date: Sun, 31 Mar 2024 06:37:19 +0000
Message-ID: <283746.c2028575570@nixpkgs.nixlore.dev>
In-Reply-To: <283746@nixpkgs.nixlore.dev>
References: <283746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283746#issuecomment-2028575570
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar signature, it turned out to be dangling symlinks  `~/.local/share/fonts` and `~/.local/share/icons` that bwrap was complaining about. Removing those fixed it.

FWIW, here is what `~/.local/share/Steam/logs/steamwebhelper.log` from a good run looks like:

```
steamwebhelper.sh[100988]: === Sat Mar 30 09:33:12 PM PDT 2024 ===
steamwebhelper.sh[100988]: Starting steamwebhelper under bootstrap sniper steam runtime at /home/jack/.local/share/Steam/ubuntu12_64/steam-runtime-sniper
x86_64-linux-gnu-capsule-capture-libs: warning: Dependencies of libnvidia-pkcs11.so.550.67 not found, ignoring: Missing dependencies: Could not find "libcrypto.so.1.1" in LD_LIBRARY_PATH "/lib64:/lib32:/steamrt/amd64/lib/x86_64-linux-gnu:/steamrt/amd64/lib:/steamrt/amd64/usr/lib/x86_64-linux-gnu:/steamrt/amd64/usr/lib:/steamrt/i386/lib/i386-linux-gnu:/steamrt/i386/lib:/steamrt/i386/usr/lib/i386-linux-gnu:/steamrt/i386/usr/lib:/run/opengl-driver/lib:/run/opengl-driver-32/lib:/nix/store/n6iy5fhpmlcj5pip44qgh3gl2mxg49yd-pipewire-1.0.4-jack/lib", ld.so.cache, DT_RUNPATH or fallback /lib:/usr/lib
x86_64-linux-gnu-capsule-capture-libs: warning: Dependencies of libnvidia-pkcs11.so.550.67 not found, ignoring: Missing dependencies: Could not find "libcrypto.so.1.1" in LD_LIBRARY_PATH "/lib64:/lib32:/steamrt/amd64/lib/x86_64-linux-gnu:/steamrt/amd64/lib:/steamrt/amd64/usr/lib/x86_64-linux-gnu:/steamrt/amd64/usr/lib:/steamrt/i386/lib/i386-linux-gnu:/steamrt/i386/lib:/steamrt/i386/usr/lib/i386-linux-gnu:/steamrt/i386/usr/lib:/run/opengl-driver/lib:/run/opengl-driver-32/lib:/nix/store/n6iy5fhpmlcj5pip44qgh3gl2mxg49yd-pipewire-1.0.4-jack/lib", ld.so.cache, DT_RUNPATH or fallback /lib:/usr/lib
x86_64-linux-gnu-capsule-capture-libs: warning: Dependencies of libnvidia-pkcs11.so.550.67 not found, ignoring: Missing dependencies: Could not find "libcrypto.so.1.1" in LD_LIBRARY_PATH "/lib64:/lib32:/steamrt/amd64/lib/x86_64-linux-gnu:/steamrt/amd64/lib:/steamrt/amd64/usr/lib/x86_64-linux-gnu:/steamrt/amd64/usr/lib:/steamrt/i386/lib/i386-linux-gnu:/steamrt/i386/lib:/steamrt/i386/usr/lib/i386-linux-gnu:/steamrt/i386/usr/lib:/run/opengl-driver/lib:/run/opengl-driver-32/lib:/nix/store/n6iy5fhpmlcj5pip44qgh3gl2mxg49yd-pipewire-1.0.4-jack/lib", ld.so.cache, DT_RUNPATH or fallback /lib:/usr/lib
pressure-vessel-wrap[101008]: W: "/run/current-system/sw/bin/getent" is unlikely to appear in "/run/host"
pressure-vessel-wrap[101008]: W: Found more than one possible libdrm data directory from provider
exec ./steamwebhelper --no-sandbox -lang=en_US -cachedir=/home/jack/.local/share/Steam/config/htmlcache -steampid=96893 -buildid=1709846872 -steamid=x -logdir=/home/jack/.local/share/Steam/logs -uimode=7 -startcount=1 -steamuniverse=Public -realm=Global -clientui=/home/jack/.local/share/Steam/clientui -steampath=/home/jack/.local/share/Steam/ubuntu12_32/steam -launcher=0 -no-restart-on-ui-mode-change --enable-smooth-scrolling --password-store=basic --log-file=/home/jack/.local/share/Steam/logs/cef_log.txt --disable-quick-menu --disable-features=DcheckIsFatal
[0331/043313.309600:ERROR:context.cc(100)] The browser_subprocess_path directory (./steamwebhelper) is not an absolute path. Defaulting to empty.
[0331/043313.326263:WARNING:crash_reporting.cc(278)] Failed to set crash key: UserID with value: 0
[0331/043313.326333:WARNING:crash_reporting.cc(278)] Failed to set crash key: BuildID with value: 1709756822
[0331/043313.326346:WARNING:crash_reporting.cc(278)] Failed to set crash key: SteamUniverse with value: Public
[0331/043313.326350:WARNING:crash_reporting.cc(278)] Failed to set crash key: Vendor with value: Valve
[0331/043313.326354:WARNING:crash_reporting.cc(278)] Failed to set crash key: Platform with value: Linux
[0331/043313.326913:INFO:crash_reporting.cc(239)] Crash reporting enabled for process: browser
[0331/043313.327823:WARNING:task_impl.cc(32)] No task runner for threadId 0
[0331/043313.328598:WARNING:task_impl.cc(32)] No task runner for threadId 0
[0331/043313.345246:WARNING:crash_reporting.cc(278)] Failed to set crash key: UserID with value: x
[0331/043313.345306:WARNING:crash_reporting.cc(278)] Failed to set crash key: BuildID with value: 1709846872
[0331/043313.345311:WARNING:crash_reporting.cc(278)] Failed to set crash key: SteamUniverse with value: Public
[0331/043313.345315:WARNING:crash_reporting.cc(278)] Failed to set crash key: Vendor with value: Valve
[0331/043313.345328:WARNING:crash_reporting.cc(278)] Failed to set crash key: Platform with value: Linux
[0331/043313.345320:WARNING:crash_reporting.cc(278)] Failed to set crash key: UserID with value: x
[0331/043313.345367:WARNING:crash_reporting.cc(278)] Failed to set crash key: BuildID with value: 1709846872
[0331/043313.345372:WARNING:crash_reporting.cc(278)] Failed to set crash key: SteamUniverse with value: Public
[0331/043313.345376:WARNING:crash_reporting.cc(278)] Failed to set crash key: Vendor with value: Valve
[0331/043313.345386:WARNING:crash_reporting.cc(278)] Failed to set crash key: Platform with value: Linux
[0331/043314.376982:INFO:crash_reporting.cc(262)] Crash reporting enabled for process: gpu-process
[0331/043314.424479:WARNING:sandbox_linux.cc(385)] InitializeSandbox() called with multiple threads in process gpu-process.
[0331/043314.503357:WARNING:crash_reporting.cc(278)] Failed to set crash key: UserID with value: x
[0331/043314.503422:WARNING:crash_reporting.cc(278)] Failed to set crash key: BuildID with value: 1709846872
[0331/043314.503426:WARNING:crash_reporting.cc(278)] Failed to set crash key: SteamUniverse with value: Public
[0331/043314.503430:WARNING:crash_reporting.cc(278)] Failed to set crash key: Vendor with value: Valve
[0331/043314.503433:WARNING:crash_reporting.cc(278)] Failed to set crash key: Platform with value: Linux
[0331/043314.503904:INFO:crash_reporting.cc(239)] Crash reporting enabled for process: utility
Forced create but already created for SharedObjectEvent
```
