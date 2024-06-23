From: "martinvonwittich" <martinvonwittich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify doesn't open after upgrade
Date: Sun, 23 Jun 2024 17:13:52 +0000
Message-ID: <295670.c2185165153@nixpkgs.nixlore.dev>
In-Reply-To: <295670@nixpkgs.nixlore.dev>
References: <295670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295670#issuecomment-2185165153
X-GitHub-Login: martinvonwittich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the `no version information available` error messages are a red herring - they are printed even when Spotify works fine. Probably people only noticed them while trying to track down why Spotify won't start, and assumed that those warnings were related the problem.

In theory, Spotify seems to have a logging infrastructure that might've been helpful to determine the actual problem; while running `execsnoop` from the `bcc` package, I can see a `--log-file=` and a `--log-severity=disable` argument:
```
548.205 spotify          196865  196580    0 /run/current-system/sw/bin/spotify
548.215 .spotify-wrappe  196865  196580    0 /nix/store/b56s7fa6wjjh2wm0qrn7rjivxi6517yr-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped
548.263 .spotify-wrappe  196868  196865    0 /nix/store/b56s7fa6wjjh2wm0qrn7rjivxi6517yr-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped --type=zygote --no-zygote-sandbox --no-sandbox --log-severity=disable --user-agent-product=Chrome/121.0.6167.139 Spotify/1.2.31.1205 --lang=en --user-data-dir=/home/martin/.cache/spotify --log-file=/nix/store/b56s7fa6wjjh2wm0qrn7rjivxi6517yr-spotify-1.2.31.1205.g4d59ad7c/share/spotify/debug.log
548.263 .spotify-wrappe  196869  196865    0 /nix/store/b56s7fa6wjjh2wm0qrn7rjivxi6517yr-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped --type=zygote --no-sandbox --log-severity=disable --user-agent-product=Chrome/121.0.6167.139 Spotify/1.2.31.1205 --lang=en --user-data-dir=/home/martin/.cache/spotify --log-file=/nix/store/b56s7fa6wjjh2wm0qrn7rjivxi6517yr-spotify-1.2.31.1205.g4d59ad7c/share/spotify/debug.log
548.363 exe              196916  196865    0 /proc/self/exe --type=utility --utility-sub-type=network.mojom.NetworkService --lang=en-US --service-sandbox-type=none --no-sandbox --log-severity=disable --user-agent-product=Chrome/121.0.6167.139 Spotify/1.2.31.1205 --lang=en --user-data-dir=/home/martin/.cache/spotify --log-file=/nix/store/b56s7fa6wjjh2wm0qrn7rjivxi6517yr-spotify-1.2.31.1205.g4d59ad7c/share/spotify/debug.log --shared-files=v8_context_snapshot_data:100 --field-trial-handle=0,i,2354234044308538917,14234759250245214987,262144 --disable-features=BackForwardCache,DocumentPictureInPictureAPI --variations-seed-version
```
Unfortunately the log file isn't created (possibly because it's not possible to write to the nix store...?), and those parameters are added by an outer Spotify process when it spawns an inner Spotify process, and I can't figure out how to override them to increase the log severity or to point it to a different log file path, so I haven't been able to get it to log anything.

Instead, I used `strace` to track down the issue: `strace -Y -yy -f -o strace.log spotify`

In the `strace.log`, I noticed that shorty before it dies with exit code 1, it attempts to read a `SingletonCookie` symlink:
```
196503<.spotify-wrappe> readlink("/home/martin/.cache/spotify/SingletonCookie",  <unfinished ...>
196506<.spotify-wrappe> gettid( <unfinished ...>
196503<.spotify-wrappe> <... readlink resumed>"243435715514811332", 4096) = 18
196506<.spotify-wrappe> <... gettid resumed>) = 196506<.spotify-wrappe>
196503<.spotify-wrappe> readlink("/tmp/.org.chromium.Chromium.XWD1G5/SingletonCookie",  <unfinished ...>
```
I deleted all `Singleton`* symlinks with `rm ~/.cache/spotify/Singleton*`, and this resolved the problem for me.

Interestingly enough, when I exit Spotify cleanly, Spotify deletes them itself. Is it possible that this issue is caused by Spotify somehow getting killed uncleanly? I tried to reproduce the issue by killing Spotify with `pkill spotify` and even `pkill -KILL spotify`, but so far I haven't been able to reproduce the issue.
