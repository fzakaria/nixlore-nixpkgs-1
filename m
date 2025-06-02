From: "zubieta" <zubieta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mopidy: pipewire dependency not available in macOS
Date: Mon, 02 Jun 2025 22:35:49 +0000
Message-ID: <407759.c2932745829@nixpkgs.nixlore.dev>
In-Reply-To: <407759@nixpkgs.nixlore.dev>
References: <407759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407759#issuecomment-2932745829
X-GitHub-Login: zubieta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I got a little more time to check this over the weekend and was able to successfully install it from local with this patch applied.

I cloned the `nixpkgs` repo fresh from master, applied the patch on top of it. Installed `mopidy` with the `mpd` and `spotify` plugins, and it all is working now 🥳 . No `pipewire` or `gi` issues!

I don't know if there is anything else needed but ifaik #407886 can be merged @amadejkastelic @fpletz.

Steps I followed to apply the patch on top of master:
```bash
git clone https://github.com/NixOS/nixpkgs.git
cd nixpkgs
git remote add fix https://github.com/amadejkastelic/nixpkgs
wget https://github.com/NixOS/nixpkgs/compare/master...amadejkastelic:nixpkgs:mopidy-darwin.diff -O mopidy.patch
git apply mopidy.patch
nix profile install $PWD#mopidy $PWD#mopidy-spotify $PWD#mopidy-mpd
```
Logs from `mopidy` after successfully installing with plugins.
```
INFO     2025-06-02 14:58:31,072 [82218:MainThread] mopidy.__main__
  Starting Mopidy 3.4.2
INFO     2025-06-02 14:58:31,090 [82218:MainThread] mopidy.config
  Loading config from builtin defaults
INFO     2025-06-02 14:58:31,091 [82218:MainThread] mopidy.config
  Loading config from file:///Users/user/.config/mopidy/mopidy.conf
INFO     2025-06-02 14:58:31,091 [82218:MainThread] mopidy.config
  Loading config from command line options
INFO     2025-06-02 14:58:31,155 [82218:MainThread] mopidy.__main__
  Enabled extensions: softwaremixer, spotify, http, mpd, iris
INFO     2025-06-02 14:58:31,155 [82218:MainThread] mopidy.__main__
  Disabled extensions: file, stream, m3u
INFO     2025-06-02 14:58:31,231 [82218:MainThread] mopidy.commands
  Starting Mopidy mixer: SoftwareMixer
INFO     2025-06-02 14:58:31,232 [82218:MainThread] mopidy.commands
  Starting Mopidy audio
INFO     2025-06-02 14:58:31,232 [82218:MainThread] mopidy.commands
  Starting Mopidy backends: SpotifyBackend
INFO     2025-06-02 14:58:31,243 [82218:Audio-2 (_actor_loop)] mopidy.audio.actor
  Audio output set to "autoaudiosink"
INFO     2025-06-02 14:58:32,331 [82218:SpotifyBackend-3 (_actor_loop)] mopidy_spotify.web
  Logged into Spotify Web API as spotifyuser
INFO     2025-06-02 14:58:32,564 [82218:SpotifyBackend-3 (_actor_loop)] mopidy_spotify.playlists
  Refreshing 8 Spotify playlists in background
INFO     2025-06-02 14:58:32,565 [82218:MainThread] mopidy.commands
  Starting Mopidy core
INFO     2025-06-02 14:58:32,571 [82218:MainThread] mopidy.commands
  Starting Mopidy frontends: HttpFrontend, MpdFrontend
INFO     2025-06-02 14:58:32,573 [82218:HttpFrontend-7 (_actor_loop)] mopidy.http.actor
  HTTP server running at [::ffff:127.0.0.1]:6680
INFO     2025-06-02 14:58:32,576 [82218:MainThread] mopidy_mpd.actor
  MPD server running at [::ffff:127.0.0.1]:6600
INFO     2025-06-02 14:58:32,577 [82218:MainThread] mopidy.commands
  Starting GLib mainloop
INFO     2025-06-02 14:58:35,118 [82218:Thread-4 (_refresh_tracks)] mopidy_spotify.playlists
  Refreshed 8 Spotify playlists
INFO     2025-06-02 15:02:54,307 [82218:MpdSession-10 (_actor_loop)] mopidy_mpd.session
  New MPD connection from [::ffff:127.0.0.1]:60346
INFO     2025-06-02 15:03:04,572 [82218:SpotifyBackend-3 (_actor_loop)] mopidy_spotify.search
  Searching Spotify for: test
INFO     2025-06-02 15:06:57,115 [82218:MpdSession-13 (_actor_loop)] mopidy_mpd.session
  New MPD connection from [::ffff:127.0.0.1]:60408
INFO     2025-06-02 15:07:09,822 [82218:MpdSession-14 (_actor_loop)] mopidy_mpd.session
  New MPD connection from [::ffff:127.0.0.1]:60411
```
