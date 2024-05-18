From: "andrewbaxter" <andrewbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JACK applications can no longer connect to pipewire with JACK support
Date: Sat, 18 May 2024 17:34:02 +0000
Message-ID: <265128.c2118895465@nixpkgs.nixlore.dev>
In-Reply-To: <265128@nixpkgs.nixlore.dev>
References: <265128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265128#issuecomment-2118895465
X-GitHub-Login: andrewbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fast! And ah, sorry, I just realized I was setting `LD_LIBRARY_PATH` to jack2 since it's loaded at runtime - I was going to edit when you replied.  Anyway, I don't know if that's typical.

But to answer directly, it doesn't. But if it loads the actual libjack2 libraries it'll look for a jack server connection in `/dev/shm/jack_default_0_0` or whatever instead of loading the pipewire library and connecting the pipewire way right? Looking at `jack_lsp` on my non-nix system with ldd it's linked to `libpipewire-0.3.so.0` and `/usr/lib/libjack.so.0` from the `pipewire-jack` package, not libjack2's libraries.

My runtime-loading app is currently doing just that, and failing to initiate the pipewire jack connection.

For background, I don't think pipewire jack does the `/dev/shm` thing, I think it's a higher-level shim and it goes via the `/run/user/1000/pipewire-0` socket which does the socket-activated pipewire startup.
