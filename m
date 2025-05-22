From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Nixos render docs split pages
Date: Thu, 22 May 2025 13:19:47 +0000
Message-ID: <409083.c2901205490@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083#issuecomment-2901205490
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried again, but on both your branch and on master it doesn't work. 

Manually running either of:
```ShellSession
$ /nix/store/0ymwjdpx0iip30m4qhbxgv3wbbp60qlx-live-server-1.2.2/bin/live-server --host=127.0.0.1 --verbose --no-css-inject --entry-file=error.html --open=/share/doc/nixos/index.html /tmp/nix-shell-99412-0/tmp.sNiNZJO18u/serve

$ nix run nixpkgs#nodePackages.live-server -- --open=/index.html
```

Does not open my browser at all.

`xdg-open http://127.0.0.1:8080/share/doc/nixos` does open my firefox to the right place though.

When I use `nixpkgs#live-server` (rust package, not from node), which is similar, it works.

I guess because it uses https://lib.rs/crates/open which [tries more commands](https://docs.rs/open/latest/src/open/unix.rs.html#8) (probably `kde-open` gets used on my system)

So I guess we could switch `devmode` to this other `live-server` to make these couple manual contributors happy? A comment in `devmode/package.nix` says that it will not work, but it does. Could also simplify the package a bit. Submitted a PR to master. Let's discuss it there.
