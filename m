From: "ralphpig" <ralphpig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma + Microsoft Edge: install site as app - fails to launch "Could not find the program"
Date: Thu, 12 Dec 2024 03:23:03 +0000
Message-ID: <356815.c2537723404@nixpkgs.nixlore.dev>
In-Reply-To: <356815@nixpkgs.nixlore.dev>
References: <356815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356815#issuecomment-2537723404
X-GitHub-Login: ralphpig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lostmsu 

When you install a PWA, it creates a `.desktop` file in `~/.local/share/applications`.

In this `.desktop` file you'll see

```desktop
Exec=microsoft-edge-stable ...
```

This tries to execute `microsoft-edge-stable` however the actual binary is `microsoft-edge`

---

I'm sure there something that can be fixed in nixos pkg, but the best workaround I've [found](https://www.reddit.com/r/NixOS/comments/nur5zv/simple_way_to_rename_symlink_or_wrap_a_system/) is to add an alias / wrapper to your `configuration.yml`:

```nix
environment.systemPackages = with pkgs; [
  ...
  microsoft-edge
  (writeShellScriptBin "microsoft-edge-stable" "exec -a $0 ${microsoft-edge}/bin/microsoft-edge $@")
  ...
];
```

This creates a system bin script `microsoft-edge-stable` that just execs the `microsoft-edge` binary.
