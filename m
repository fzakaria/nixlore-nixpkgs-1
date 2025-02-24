From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild --fast is not equivalent to --no-build-nix (as the docs state)
Date: Mon, 24 Feb 2025 05:38:16 +0000
Message-ID: <384685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384685
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nixos-rebuild` manual page [states](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8#L281-L286):

> **--fast**: Equivalent to --no-build-nix. This option is useful if you call nixos-rebuild frequently (e.g. if you’re hacking on a NixOS module).

This is not strictly true, however. While `--fast` does indeed set `--no-build-nix`, it _also_ [prevents `nixos-rebuild` from being built and reexecuted from the system package set](https://github.com/NixOS/nixpkgs/blob/3349acd765bdffe454f7c8bbc450855577c1a6cf/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L487), which is especially useful when the intended `--build-host` is of another architecture (though it's arguably a bug that the `--build-host` isn't used for this case as well in the first place).

I'm not sure what the behaviour is in `nixos-rebuild-ng`.

cc @Profpatsch @thiagokokada

---
GitHub: https://github.com/NixOS/nixpkgs/issues/384685
