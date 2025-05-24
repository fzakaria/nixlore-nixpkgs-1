From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web-unwrapped,desktop}: 1.11.100 -> 1.11.102
Date: Sat, 24 May 2025 16:29:34 +0000
Message-ID: <410555.c2906915828@nixpkgs.nixlore.dev>
In-Reply-To: <410555@nixpkgs.nixlore.dev>
References: <410555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410555#issuecomment-2906915828
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails for me a sway user with `XDG_CURRENT_DESKTOP="sway"`. Launching element desktop fails with:

![screenshot-2025-05-24_18-05-1748104018](https://github.com/user-attachments/assets/0555c062-e2aa-4d09-ae85-2473dad5daec)

backtrace
<pre>
[nix-shell:~/.cache/nixpkgs-review/pr-410555-5]$ ./results/element-desktop-x86_64-linux/bin/element-desktop
/home/leona/.config/Element exists: yes
/home/leona/.config/Riot exists: no
Reached Electron ready state
Loading app config: /nix/store/jq7g7vzv86g6lfrk32zlnrli9pi3nmxj-element-desktop-1.11.101/share/element/webapp/config.json
Loading local config: /home/leona/.config/Element/config.json
Skipping nonexistent file: /home/leona/.config/Element/config.json
No update_base_url is defined: auto update is disabled
Fetching translation json for locale: en_EN
Changing application language to en
Fetching translation json for locale: en
Resetting the UI components after locale change
Resetting the UI components after locale change
Ensuring storage is ready
safeStorage backend 'basic_text' selected, 'undefined' in config.
(node:564284) [DEP0044] DeprecationWarning: The `util.isArray` API is deprecated. Please use `Array.isArray()` instead.
(Use `electron --trace-deprecation ...` to show where the warning was created)
</pre>

Starting element desktop with `XDG_CURRENT_DESKTOP="GNOME"` explicitly set (I use Gnome Keyring) works.

backtrace
<pre>
[nix-shell:~/.cache/nixpkgs-review/pr-410555-5]$ XDG_CURRENT_DESKTOP="GNOME" ./results/element-desktop-x86_64-linux/bin/element-desktop
/home/leona/.config/Element exists: yes
/home/leona/.config/Riot exists: no
Reached Electron ready state
Loading app config: /nix/store/jq7g7vzv86g6lfrk32zlnrli9pi3nmxj-element-desktop-1.11.101/share/element/webapp/config.json
Loading local config: /home/leona/.config/Element/config.json
Skipping nonexistent file: /home/leona/.config/Element/config.json
No update_base_url is defined: auto update is disabled
Fetching translation json for locale: en_EN
Changing application language to en
Fetching translation json for locale: en
Resetting the UI components after locale change
Resetting the UI components after locale change
Ensuring storage is ready
safeStorage backend 'gnome_libsecret' selected, 'undefined' in config.
Using storage mode 'encrypted' with backend 'gnome_libsecret'
Opening main window
(node:564655) [DEP0044] DeprecationWarning: The `util.isArray` API is deprecated. Please use `Array.isArray()` instead.
Changing application language to en...` to show where the warning was created)
Fetching translation json for locale: en
Resetting the UI components after locale change
Migrating secret from keytar @leona:leona.is|MYSESSIONID
Migrating secret from keytar seshat|@leona:leona.is|MYSESSIONID
2025-05-24 18:21:15.983: WARN CORE sqlcipherCodecAttach: no codec attached to db
2025-05-24 18:21:16.077: WARN CORE sqlcipherCodecAttach: no codec attached to db
(node:564655) MaxListenersExceededWarning: Possible EventEmitter memory leak detected. 11 serverSupportedVersions listeners added to [IpcMainImpl]. MaxListeners is 10. Use emitter.setMaxListeners() to increase limit
(node:564655) MaxListenersExceededWarning: Possible EventEmitter memory leak detected. 11 userAccessToken listeners added to [IpcMainImpl]. MaxListeners is 10. Use emitter.setMaxListeners() to increase limit
(node:564655) MaxListenersExceededWarning: Possible EventEmitter memory leak detected. 11 serverSupportedVersions listeners added to [IpcMainImpl]. MaxListeners is 10. Use emitter.setMaxListeners() to increase limit
(node:564655) MaxListenersExceededWarning: Possible EventEmitter memory leak detected. 11 homeserverUrl listeners added to [IpcMainImpl]. MaxListeners is 10. Use emitter.setMaxListeners() to increase limit
(node:564655) MaxListenersExceededWarning: Possible EventEmitter memory leak detected. 11 userAccessToken listeners added to [IpcMainImpl]. MaxListeners is 10. Use emitter.setMaxListeners() to increase limit
(node:564655) MaxListenersExceededWarning: Possible EventEmitter memory leak detected. 11 homeserverUrl listeners added to [IpcMainImpl]. MaxListeners is 10. Use emitter.setMaxListeners() to increase limit
(node:564655) MaxListenersExceededWarning: Possible EventEmitter memory leak detected. 11 userAccessToken listeners added to [IpcMainImpl]. MaxListeners is 10. Use emitter.setMaxListeners() to increase limit
2025-05-24 18:21:28.124: WARN CORE sqlcipherCodecAttach: no codec attached to db                                                  (node:564655) MaxListenersExceededWarning: Possible EventEmitter memory leak detected. 11 serverSupportedVersions listeners added to [IpcMainImpl]. MaxListeners is 10. Use emitter.setMaxListeners() to increase limit
(node:564655) MaxListenersExceededWarning: Possible EventEmitter memory leak detected. 11 userAccessToken listeners added to [IpcMainImpl]. MaxListeners is 10. Use emitter.setMaxListeners() to increase limit
(node:564655) MaxListenersExceededWarning: Possible EventEmitter memory leak detected. 11 homeserverUrl listeners added to [IpcMainImpl]. MaxListeners is 10. Use emitter.setMaxListeners() to increase limit
</pre>

upstream PR introducing this: https://github.com/element-hq/element-desktop/pull/2227

This is non-obvious to our users and should be avoided. Either by upstream adding better auto-detection or we improve it.
