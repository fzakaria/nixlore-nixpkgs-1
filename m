From: "aaronpkelly" <aaronpkelly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift
Date: Sat, 24 Aug 2024 14:40:24 +0000
Message-ID: <327836.c2308416760@nixpkgs.nixlore.dev>
In-Reply-To: <327836@nixpkgs.nixlore.dev>
References: <327836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327836#issuecomment-2308416760
X-GitHub-Login: aaronpkelly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @yelite for your flakes workaround

I don't use flakes myself, so one workaround I'm using for the moment is excluding all packages that pull in `swift` as a dependency.

To do this:
- I generated a derivation of my next system rebuild
- looked at the dependency tree, found out which packages are pulling in swift
- excluded them from my darwin-configuration.nix
- repeated the above steps, removing packages until `swift` no longer appeared

Here are the commands... I generated a derivation my next rebuild by using `--dry-run`:

```
$ darwin-rebuild switch --dry-run
building the system configuration...
trace: warning: nixfmt was renamed to nixfmt-classic. The nixfmt attribute may be used for the new RFC 166-style formatter in the future, which is currently available as nixfmt-rfc-style
these 107 derivations will be built:
/nix/store/9cvhkxbx69pd8w9kw9xwcccn98bxdwc6-swift-5.8.drv
/nix/store/52bvqras0kmavb9x7mg5x2w8bjkfwwkc-swift-wrapper-5.8.drv
/nix/store/84a9v245r6829j6spf61bbv72a70s409-fix-stdlib-path.patch.drv
...
/nix/store/i37yr1qrlg15cjrv1rj5rmvsnrwh3asa-darwin-system-24.05pre634371.29e8e22b42cc+darwin4.drv
```

That's my next derivation there on the last line. I turned this next derivation into a dependency tree (i output it to a file so I could browse it a bit easier):

```
nix-store --query --tree /nix/store/i37yr1qrlg15cjrv1rj5rmvsnrwh3asa-darwin-system-24.05pre634371.29e8e22b42cc+darwin4.drv > ~/output_dependencies_next
```

After squinting hard at that file for a bit, it turns out that `mpv`, or anything that depends on `mpv`, will also pull in `swift` as a dependency. This is unfortunate because mpv is pretty incredible and I'd hate to go without it. So, I excluded `mpv`, and a few other packages like `yt-dlp`, `somafmcli` and `curseradio`.

After excluding the above, the dependency tree of my next generation didn't include `swift`, and I was finally able to run `darwin-rebuild switch` to completion
