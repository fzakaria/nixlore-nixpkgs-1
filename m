From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazecor: rule for Dygma Defy serial dev
Date: Mon, 18 Nov 2024 11:36:04 +0000
Message-ID: <349215.c2482788294@nixpkgs.nixlore.dev>
In-Reply-To: <349215@nixpkgs.nixlore.dev>
References: <349215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349215#issuecomment-2482788294
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I can confirm that removing myself from `dialout` group without this patch will not allow me to access the /dev/ttyACM0.
- I also use systemd and do not see any `tty*` devices managed with `loginctl seat-status`.

- Applying this patch (just adding your Nixos as a flake input and using your bazcore) did not work (`getfacl /dev/ttyACM0` returns the same stuff?) . I guess I am doing something wrong...
  Anybody knows when the `$out/lib/udev/...` files are applied? Are these files assembled by NixOS globally somehow, or who interacts with the `udev` rules in the `/nix/store` paths?
