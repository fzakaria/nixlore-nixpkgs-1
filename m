From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB scanner does not work because SANE tries to write to lock file in /nix/store
Date: Sun, 10 Dec 2023 06:48:49 +0000
Message-ID: <273280.c1848875571@nixpkgs.nixlore.dev>
In-Reply-To: <273280@nixpkgs.nixlore.dev>
References: <273280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273280#issuecomment-1848875571
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In PR #273286 I made an option to set the `sane-backends` package without mass rebuilds.

With that, the following workarounds make the scanner work:

```nix
  hardware.sane.enable = true; # enables support for SANE scanners
  hardware.sane.backends-package = pkgs.sane-backends.overrideAttrs (old: {
    configureFlags = (old.configureFlags or []) ++ [
      # "--localstatedir=/var" # `sane-backends` puts e.g. lock files in here, must not be in /nix/store
      # "--with-lockdir=/var/lock/sane" # `sane-backends` puts e.g. lock files in here, must not be in /nix/store

      # Ugly workaround for https://github.com/NixOS/nixpkgs/issues/273280#issuecomment-1848873028
      # Really we should make `sane-backends` be able to provide a real lock dir (e.g. `/var/lock/sane`).
      "--disable-locking"
    ];
    # Alternative workaround for https://github.com/NixOS/nixpkgs/issues/273280#issuecomment-1848873028
    # We'd prefer to just set in `configureFlags`
    #     "--localstatedir=/var" # `sane-backends` puts e.g. lock files in here, must not be in /nix/store
    # but that does not work because the install step tries to create this directory,
    # which fails in the nix build sandbox.
    # So instead, we set the preprocessor variable directly, see:
    #     https://gitlab.com/sane-project/backends/-/blob/65779d6b595547d155a1954958bce5faaad45a5d/configure.ac#L635-652
    # A problem is that this lock dir also needs to exist and have write permissions.
    # Right now you have to do that manually with:
    #     sudo mkdir -p /var/lock/sane && sudo chown root:scanner /var/lock/sane && sudo chmod g+w /var/lock/sane
    # Maybe we should use the `scanner` group for that, and/or configure it with systemd `tmpfiles`.
    #NIX_CFLAGS_COMPILE = "-DPATH_SANE_LOCK_DIR=/var/lock/sane";
  });
```

Now I can scan.
