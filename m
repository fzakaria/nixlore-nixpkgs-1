From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vm build via linux-builder vm sometimes fails on macOS when copying files to nix-store-image
Date: Sat, 02 Mar 2024 06:46:49 +0000
Message-ID: <292737.c1974460165@nixpkgs.nixlore.dev>
In-Reply-To: <292737@nixpkgs.nixlore.dev>
References: <292737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292737#issuecomment-1974460165
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing what is happening is that your Linux builder ran out of disk space.  If you run `nix-collect-garbage` on the builder that should free up space.  You can also deploy a Linux builder that has more disk space, although I'm not sure if `nix-darwin` makes that configurable or not, but the `macos-builder.nix` module has an option for configuring that:

https://github.com/NixOS/nixpkgs/blob/df41961bd4b7e838cb997543ea1297f4cbd7da15/nixos/modules/profiles/macos-builder.nix#L31-L36
