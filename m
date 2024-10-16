From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plexamp: add ozone platform hint for wayland
Date: Wed, 16 Oct 2024 11:40:14 +0000
Message-ID: <335867.c2416560970@nixpkgs.nixlore.dev>
In-Reply-To: <335867@nixpkgs.nixlore.dev>
References: <335867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335867#issuecomment-2416560970
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce your issue under Sway:

```text
$ NIXPKGS_ALLOW_UNFREE=1 WAYLAND_DISPLAY= nix run --impure .#plexamp
```

Makes Plexamp open under Xwayland (confirmed with `nix run nixpkgs#xorg.xlsclients`). You can confirm what flags are being passed using `bash -x plexamp`:

```text
$ NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#plexamp
```

```text
$ bash -x ./result/bin/plexamp 
+ exec -a ./result/bin/plexamp /nix/store/3s8h2vldw5mg587hjgmmhvkxh9r2cys3-plexamp-4.11.2/bin/.plexamp-wrapped --ozone-platform-hint=auto --enable-features=WaylandWindowDecorations
```

```text
$ WAYLAND_DISPLAY= bash -x ./result/bin/plexamp 
+ exec -a ./result/bin/plexamp /nix/store/3s8h2vldw5mg587hjgmmhvkxh9r2cys3-plexamp-4.11.2/bin/.plexamp-wrapped
```
