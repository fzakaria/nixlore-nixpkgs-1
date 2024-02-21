From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent update causes VLC to segfault
Date: Wed, 21 Feb 2024 17:36:26 +0000
Message-ID: <283083.c1957438213@nixpkgs.nixlore.dev>
In-Reply-To: <283083@nixpkgs.nixlore.dev>
References: <283083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283083#issuecomment-1957438213
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #288398 did not solve the issue for me.

Did you build it yourself from the staging branch? Note that the patch hasn't reached master yet. 

In my home flake I currently install it like this:

```nix
  no-segfault-vlc = pkgs.vlc.override {
    ffmpeg = pkgs.ffmpeg.overrideAttrs (self: prev: { 
      patches = prev.patches ++ [
        (pkgs.fetchpatch {
          url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/e9c93009fc34ca9dfcf0c6f2ed90ef1df298abf7";
          hash = "sha256-aE9WN7a2INbss7oRys+AC9d9+yBzlJdeBRcwSDpG0Qw=";
        })
      ]; 
    });
  };
```
