From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Espanso not working on Wayland with NVIDIA GPU
Date: Thu, 03 Oct 2024 19:47:55 +0000
Message-ID: <346221.c2392204556@nixpkgs.nixlore.dev>
In-Reply-To: <346221@nixpkgs.nixlore.dev>
References: <346221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346221#issuecomment-2392204556
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> WM: KWin (X11)

Hah, this got me thinking. And then I found my error. I was not selecting the Plasma Wayland session at the login screen, I thought `services.displayManager.defaultSession = "plasma";` will do that automatically.

Espanso actually does work, sorry for the noise!

```
21:44:46 [daemon(2540)] [INFO] reading configs from: "/home/omega/.config/espanso"
21:44:46 [daemon(2540)] [INFO] reading packages from: "/home/omega/.config/espanso/match/packages"
21:44:46 [daemon(2540)] [INFO] using runtime dir: "/home/omega/.cache/espanso"
21:44:46 [daemon(2540)] [INFO] system info: NixOS v24.11 - kernel: 6.6.52
21:44:46 [daemon(2540)] [WARN] keyboard layout watcher couldn't determine active layout.
21:44:46 [daemon(2540)] [INFO] watching for changes in path: "/home/omega/.config/espanso"
21:44:46 [daemon(2540)] [INFO] espanso version: 2.2.1
21:44:46 [daemon(2540)] [INFO] spawning the worker process...
21:44:46 [daemon(2540)] [INFO] binded to IPC unix socket: /home/omega/.cache/espanso/espansodaemonv2.sock
21:44:46 [worker(2556)] [INFO] reading configs from: "/home/omega/.config/espanso"
21:44:46 [worker(2556)] [INFO] reading packages from: "/home/omega/.config/espanso/match/packages"
21:44:46 [worker(2556)] [INFO] using runtime dir: "/home/omega/.cache/espanso"
21:44:46 [worker(2556)] [INFO] system info: NixOS v24.11 - kernel: 6.6.52
21:44:46 [worker(2556)] [INFO] binded to IPC unix socket: /home/omega/.cache/espanso/espansoworkerv2.sock
21:44:46 [worker(2556)] [INFO] using WaylandAppInfoProvider
21:44:46 [worker(2556)] [WARN] EVDEV backend is being used, but without enabling linux capabilities.
21:44:46 [worker(2556)] [INFO] monitoring the status of the daemon process
21:44:46 [worker(2556)] [WARN]   Although you CAN run espanso EVDEV backend as root, it's not recommended due
21:44:46 [worker(2556)] [WARN]   to security reasons. Espanso supports linux capabilities to limit the attack surface
21:44:46 [worker(2556)] [WARN]   area by only leveraging on the CAP_DAC_OVERRIDE capability (needed to work with
21:44:46 [worker(2556)] [WARN]   /dev/input/* devices to detect and inject text) and disabling it as soon as the
21:44:46 [worker(2556)] [WARN]   initial setup is completed.
21:44:46 [worker(2556)] [WARN] unable to determine keyboard layout automatically, please explicitly specify it in the configuration.
21:44:46 [worker(2556)] [INFO] using EVDEVSource
21:44:47 [worker(2556)] [INFO] Querying modifier status...
21:44:47 [worker(2556)] [WARN] unable to determine keyboard layout automatically, please explicitly specify it in the configuration.
21:44:47 [worker(2556)] [INFO] using EVDEVInjector
21:44:47 [worker(2556)] [INFO] using WaylandFallbackClipboard
21:44:50 [worker(2556)] [ERROR] Unable to show notification: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
```
