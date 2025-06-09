From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wifiman: init at 1.2.8
Date: Mon, 09 Jun 2025 22:33:40 +0000
Message-ID: <371556.c2957188638@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556#issuecomment-2957188638
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I now have the desktop GUI running and connecting to the background service when launched manually.
So far it looks like wifi scanning and unifi discovery is mostly working. Despite having an Intel Wifi 6E card, 5Ghz toggle is not selectable. Also seems there is no local speed test option with discovred unifi routers - vs current the Android app. Auto detection of system's color theme (i.e. light vs dark mode), doesn't seem to work as well.

- https://github.com/NixOS/nixpkgs/compare/master...ruffsl:pkg-wifiman-2
- 7fb8aefc6bcf0bb0dd600cc8218dced02bfa3c95

```shell
[~/git/NixOS/nixpkgs/pkgs/by-name/wi/wifiman]$ nix develop .
[~/git/NixOS/nixpkgs/pkgs/by-name/wi/wifiman]$ wi-fiman-desktop 

** (wi-fiman-desktop:1919721): WARNING **: 17:21:42.727: webkit_settings_set_enable_offline_web_application_cache is deprecated and does nothing.
/run/current-system/sw/bin/xdg-mime: line 863: qtpaths: command not found
```

```
[~/git/NixOS/nixpkgs/pkgs/by-name/wi/wifiman]$ nix develop .
[~/git/NixOS/nixpkgs/pkgs/by-name/wi/wifiman]$ sudo wifiman-desktopd 
2025-06-09T17:21:32-05:00 WARNING: Error opening or creating file:open /nix/store/kb5laskg3g8algwr95gi50vmmd7jdg4g-wifiman-1.1.3/lib/wi-fiman-desktop/wifiman-desktop.log: read-only file system
2025-06-09T17:21:32-05:00 INFO: Logger level:
2025-06-09T17:21:32-05:00 INFO: Is logger in dev mode (logging to console):false
2025-06-09T17:21:32-05:00 INFO: Starting cleaning cron
2025-06-09T17:21:32-05:00 INFO: Running Go service version 1.1.3-production
2025-06-09T17:21:32-05:00 INFO: Date: 2025-06-09T17:21:32-05:00
...
```
