From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scarab: Apply scaling factor in Wayland
Date: Sun, 10 Nov 2024 01:48:04 +0000
Message-ID: <348427.c2466542825@nixpkgs.nixlore.dev>
In-Reply-To: <348427@nixpkgs.nixlore.dev>
References: <348427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348427#issuecomment-2466542825
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I should have actually tried to run this before.  Without `gsettings` available I get this log noise:

```
/nix/store/z3fbayxg8aj5acjpmyfk6ln2cws8fd0l-scaling-settings.bash: line 2: type: gsettings: not found
```

I think using `command -v` instead of `type` would fix this.  Or maybe `type -p`?  I'm not 100% sure of the pros/cons of those.  Looks like the former is a bit more common in the repo.

If `$DISPLAY` is not set, I `xrdb` fails and doesn't try to start Scarab.  That's presumably the same with any failure of either `xrdb` or `gsettings`.  In the case of `DISPLAY` not being set, the app won't even run, so maybe it's not a big deal.  However, if we were going to apply this script to more packages, we'd have to be careful.  I believe some of them have non-graphical interfaces using the same executable (even if it's just something like `--version` handling).


Also...

On my laptop I'm using gnome+wayland, and 192 dpi.  For some reason, `gsettings` returns `uint32 0`, and `xrdb` reports `192`.  Because the check for 0 is after the `xrdb` block, it never actually tries to run `xrdb`, and launches without a scaling setting.  Perhaps the 0 check should be specific to `gsettings`, since it's a documented default there.
