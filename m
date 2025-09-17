From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spotify: attempts to update itself
Date: Wed, 17 Sep 2025 19:47:35 +0000
Message-ID: <404502.c3304356653@nixpkgs.nixlore.dev>
In-Reply-To: <404502@nixpkgs.nixlore.dev>
References: <404502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404502#issuecomment-3304356653
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got the following in my [dotfiles](https://github.com/Enzime/dotfiles-nix/blob/main/modules/graphical.nix#L86-L94):

```nix
{
  home.activation.disableSpotifyUpdates = lib.mkIf hostPlatform.isDarwin
    (lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      SPOTIFY_UPDATE_DIR=~/Library/Application\ Support/Spotify/PersistentCache/Update
      if ! /usr/bin/stat -f "%Sf" "$SPOTIFY_UPDATE_DIR" 2> /dev/null | grep -q uchg; then
        rm -rf "$SPOTIFY_UPDATE_DIR"
        mkdir -p "$SPOTIFY_UPDATE_DIR"
        /usr/bin/chflags uchg "$SPOTIFY_UPDATE_DIR"
      fi
    '');
}
```
