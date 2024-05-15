From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: "winegstreamer: failed to create decodebin, are 64-bit GStreamer "base" plugins installed?" Seeing this error with Bottles when running a game
Date: Wed, 15 May 2024 08:45:19 +0000
Message-ID: <311004.c2111923059@nixpkgs.nixlore.dev>
In-Reply-To: <311004@nixpkgs.nixlore.dev>
References: <311004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311004#issuecomment-2111923059
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How were you adding that env var/running stuff?

I simply ran from the terminal
```
G_MESSAGES_DEBUG=all /path/to/bottles &> filename.log
```
(With `/path/to/bottles` being the path returned by `nix-build`, plus `/bin/bottles`)


By the way, I remembered one thing.
GStreamer didn't always work out of the box on Bottles: it required that `buildFHSEnv` had the following:
```nix
  # `/usr` is optional
  profile = ''
    export GST_PLUGIN_PATH=/usr/lib32/gstreamer-1.0:/usr/lib64/gstreamer-1.0
  '';
```
This workaround was later not needed (I'm not going to bisect when).

Trying this today, it still solves the problem. (I've added logs)
However, it _is_ a workaround (and I assume that packages like Lutris or Heroic would also need it, if using system libs).
