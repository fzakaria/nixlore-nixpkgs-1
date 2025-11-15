From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libfprint-2-tod1-vfs0090
Date: Sat, 15 Nov 2025 17:44:31 +0000
Message-ID: <390101.c3536715739@nixpkgs.nixlore.dev>
In-Reply-To: <390101@nixpkgs.nixlore.dev>
References: <390101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390101#issuecomment-3536715739
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This overlay with that ArchLinux fork works for me:
```
  nixpkgs.overlays = [
    (final: prev: {
      # Use gugah's libfprint fork with vfs009x support
      libfprint = prev.libfprint.overrideAttrs (old: rec {
        pname = "libfprint-vfs009x";

        # This is just cosmetic; set it to something that helps you remember
        version = "1.94.9+vfs009x";

        # Use the values from:
        #   nix-prefetch-git --url https://gitlab.archlinux.org/gugah/libfprint.git \
        #                    --rev refs/heads/vfs009x
        src = final.fetchgit {
          url    = "https://gitlab.archlinux.org/gugah/libfprint.git";
          rev    = "450e6aea0f5c92b3719d910c0defb2c85b0746df";
          sha256 = "sha256-Rm62zo2PRO1GlN8I9+r7MOl9q4AlUixrD1Y13Of8Xmw=";
        };
	buildInputs = (old.buildInputs or [ ]) ++ [ final.nss ];

        # Keep any patches Nixpkgs already applies to libfprint
        patches = (old.patches or [ ]);
      });

      # Optionally expose it explicitly as a separate name too
      libfprint-vfs009x = final.libfprint;
    })
  ];
```

and to set it up:
```
    fprintd = {
      enable = true;
      tod.enable = false;
    };
```
We should migrate to this more up-to-date fork if possible. There were patches to the original version that have been merged in the fork.
