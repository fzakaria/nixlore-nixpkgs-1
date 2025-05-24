From: "zubieta" <zubieta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mopidy: pipewire dependency not available in macOS
Date: Sat, 24 May 2025 01:53:55 +0000
Message-ID: <407759.c2906285807@nixpkgs.nixlore.dev>
In-Reply-To: <407759@nixpkgs.nixlore.dev>
References: <407759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407759#issuecomment-2906285807
X-GitHub-Login: zubieta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that #408086 was completed I was able to successfully build mopidy in local with:
```bash
git remote add amadejkastelic https://github.com/amadejkastelic/nixpkgs
git fetch --all
git switch amadejkastelic/mopidy-darwin
git pull --rebase upstream/master
export NIXPKGS=$PWD
nix-build $NIXPKGS -A mopidy
```
 Then running:
```bash
./result/bin/mopidy

** (gst-plugin-scanner:36294): CRITICAL **: 18:44:32.257: pygobject initialization failed: could not import gobject (error was: ModuleNotFoundError("No module named 'gi'"))

INFO     2025-05-23 18:44:32,309 [36293:MainThread] mopidy.__main__
  Starting Mopidy 3.4.2
INFO     2025-05-23 18:44:32,325 [36293:MainThread] mopidy.config
  Loading config from builtin defaults
INFO     2025-05-23 18:44:32,325 [36293:MainThread] mopidy.config
  Loading config from file:///Users/user/.config/mopidy/mopidy.conf
INFO     2025-05-23 18:44:32,326 [36293:MainThread] mopidy.config
  Loading config from command line options
WARNING  2025-05-23 18:44:32,330 [36293:MainThread] mopidy.config
  Ignoring config section 'mpd' because no matching extension was found
WARNING  2025-05-23 18:44:32,330 [36293:MainThread] mopidy.config
  Ignoring config section 'spotify' because no matching extension was found
WARNING  2025-05-23 18:44:32,330 [36293:MainThread] mopidy.config
  Ignoring config section 'podcast' because no matching extension was found
INFO     2025-05-23 18:44:32,503 [36293:MainThread] mopidy.__main__
  Enabled extensions: softwaremixer
INFO     2025-05-23 18:44:32,503 [36293:MainThread] mopidy.__main__
  Disabled extensions: http, m3u, stream, file
INFO     2025-05-23 18:44:32,605 [36293:MainThread] mopidy.commands
  Starting Mopidy mixer: SoftwareMixer
INFO     2025-05-23 18:44:32,606 [36293:MainThread] mopidy.commands
  Starting Mopidy audio
INFO     2025-05-23 18:44:32,607 [36293:MainThread] mopidy.commands
  Starting Mopidy backends: none
INFO     2025-05-23 18:44:32,607 [36293:MainThread] mopidy.commands
  Starting Mopidy core
INFO     2025-05-23 18:44:32,609 [36293:MainThread] mopidy.commands
  Starting Mopidy frontends: none
INFO     2025-05-23 18:44:32,611 [36293:MainThread] mopidy.commands
  Starting GLib mainloop
INFO     2025-05-23 18:44:32,614 [36293:Audio-2 (_actor_loop)] mopidy.audio.actor
  Audio output set to "autoaudiosink"
```

It does complain about the `No module named 'gi'` and I haven't yet been able to actually play anything and test it because I'm not sure how to build it with the spotify plugin yet (Again I'm still new to nix). But at the very least seems to build.
