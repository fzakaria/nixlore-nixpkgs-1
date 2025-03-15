From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: init at 0.10.9-unstable-2025-03-11
Date: Sat, 15 Mar 2025 13:31:22 +0000
Message-ID: <389363.c2726556625@nixpkgs.nixlore.dev>
In-Reply-To: <389363@nixpkgs.nixlore.dev>
References: <389363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389363#issuecomment-2726556625
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What we could do is overwrite `XDG_DATA_DIRS` for logseq because this really seems like a NixOS+Plasma problem (most entries in `XDG_DATA_DIRS` are `/nix/store/aaaa-some-kde-package/share`). 

If I do:
```
XDG_DATA_DIRS="$(realpath ./result/share)" ./result/bin/logseq
```

...everything still works and startup time gets down to ~4s!!!

Then, it might be useful to include a `Logseq.desktop` file as the app seems to depend on such a file existing. `electron-builder` comes up with https://gist.github.com/dtomvan/68a10bd4e3eff98e1c8f37b73a355bf2. Then just `ln -s static/icon.png $out/share/icons/hicolor/1024x1024/apps/Logseq.png` and I think it should then also appear correctly in the application menu.
