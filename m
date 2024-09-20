From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Fri, 20 Sep 2024 05:29:07 +0000
Message-ID: <341219.c2362855513@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2362855513
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh this is more interesting

```
env -i HOME=$HOME steam
steam.sh[351601]: Running Steam on nixos 24.11 64-bit
steam.sh[351601]: STEAM_RUNTIME is enabled automatically
setup.sh[351671]: Steam runtime environment up-to-date!
steam.sh[351601]: Steam client's requirements are satisfied
[2024-09-19 23:28:28] Startup - updater built Sep 17 2024 20:02:19
[2024-09-19 23:28:28] Startup - Steam Client launched with: '/home/fabian/.local/share/Steam/ubuntu12_32/steam' '-srt-logger-opened'
09/19 23:28:28 minidumps folder is set to /tmp/dumps
09/19 23:28:28 Init: Installing breakpad exception handler for appid(steam)/version(1726604483)/tid(351729)
src/steamexe/updateui_xwin.cpp (341) : Could not open connection to X
src/steamexe/updateui_xwin.cpp (341) : Could not open connection to X
09/19 23:28:28 Init: Installing breakpad exception handler for appid(steam)/version(1726604483)/tid(351729)
Error: Check your DISPLAY environment variable and make sure that you have enabled X.
If you are running remotely, make sure that you have a remote connection which will allow an X connection.

For more information visit https://support.steampowered.com/kb_article.php?ref=4050-WOJB-0608
Using host zenity for message
assert_20240919232828_4.dmp[351734]: Uploading dump (out-of-process)
/tmp/dumps/assert_20240919232828_4.dmp
src/steamexe/main.cpp (1300) : failed to initialize update status ui, or create initial window
src/steamexe/main.cpp (1300) : failed to initialize update status ui, or create initial window
09/19 23:28:28 Init: Installing breakpad exception handler for appid(steam)/version(1726604483)/tid(351729)
assert_20240919232828_7.dmp[351740]: Uploading dump (out-of-process)
/tmp/dumps/assert_20240919232828_7.dmp
Error:
Unable to open a connection to X

Check your DISPLAY environment variable and make sure that you have enabled X.
If you are running remotely, make sure that you have a remote connection which will allow an X connection.

For more information visit https://support.steampowered.com/kb_article.php?ref=4050-WOJB-0608
```

will attempt on xorg instead of wayland
