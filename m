From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: init at 0.10.9-unstable-2025-03-11
Date: Sat, 15 Mar 2025 12:22:48 +0000
Message-ID: <389363.c2726486280@nixpkgs.nixlore.dev>
In-Reply-To: <389363@nixpkgs.nixlore.dev>
References: <389363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389363#issuecomment-2726486280
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix Blockbench launches within a second or two, same for just electron. Logseq could be trying to do some logging stuff or something.

It gets stuck at `(rsapi) init loggers`. Disabling internet connection, however, doesn't help. But when looking at `btop`, I see the six-or-so `electron` processes doing almost nothing for a while. Then one starts spinning up for a second or so et voila Logseq starts immediately.

I found that the flatpak version has some more logs around `(rsapi) init loggers`:
```
[3:0315/115540.716579:ERROR:bus.cc(407)] Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
(rsapi) init loggers
LaunchProcess: failed to execvp:
xdg-settings
[3:0315/115541.365399:ERROR:bus.cc(407)] Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
[3:0315/115541.365491:ERROR:bus.cc(407)] Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
LaunchProcess: failed to execvp:
xdg-settings
11:57:58.934 › Logseq App(0.10.9) Starting...
11:57:58.938 › restore proxy settings {:type "system"}
11:57:58.939 › set proxy to {:type "system"}
11:58:01.214 › :electron.handler/watch-dir {:path "/home/tomvd/.logseq/config"}
[3:0315/115802.774175:ERROR:bus.cc(407)] Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
[3:0315/115802.774250:ERROR:bus.cc(407)] Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
[3:0315/115802.774355:ERROR:bus.cc(407)] Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
[3:0315/115802.774447:ERROR:bus.cc(407)] Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
[3:0315/115802.774538:ERROR:bus.cc(407)] Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
```

But it seems specific to logseq that its trying to access `xdg-settings` in some way. And yes: it executes `xdg-settings set default-url-scheme-handler logseq Logseq.desktop` twice, which both take 7 seconds. The thing is, it seems like `xdg-mime` is searching through the file system to find some Logseq.desktop (keep in mind all this cannot happen on flatpak). You see, my `$XDG_DATA_DIRS` has 273 entries (186 duplicates for some reason) which in total contain 41k files (but when you include the duplicates that figure becomes 144k), so that explains why these operations tend to be so slow. But I digress...

So as it turns out, that command gets run by electron through a natively implemented function called `setAsDefaultProtocolClient`. It's called under `src/electron/electron/core.cljs:63` in logseq. I don't know anything about clojure, but I just commented out that line, rebuilt and all of a sudden my startuptime is just 15 seconds...

We could patch this behaviour out but I think it's better to tell this to the Logseq devs as they must know the intent. This might as well be unintentional, as the [commit message reads "debug: scheme"](https://github.com/logseq/logseq/pull/3839/commits/25d3958bec719242d9366268efc3d47bbda64ff9) when it got added almost 3 years ago.

Sorry for my ramblings but I think this nicely documents this issue. I'll report this to them.
