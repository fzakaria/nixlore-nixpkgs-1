From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: implement build-image
Date: Thu, 09 Jan 2025 10:12:29 +0000
Message-ID: <371142.c2579687448@nixpkgs.nixlore.dev>
In-Reply-To: <371142@nixpkgs.nixlore.dev>
References: <371142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371142#issuecomment-2579687448
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully built images with this :)

> I would appreciate the testing, especially if you can test the non-Flakes code path since I have no systems to test it.

For a simple test of the CLI, I think it's enough do to that with a minimal nixos instance? i.e. with `file.nix` being
```
{
  pkgs ? import <nixpkgs> { },
}:
pkgs.nixos {
  system.stateVersion = "25.05";
}
```
You could test the `--file` param with i.e.:
`nixos-rebuild-ng build-image --image-variant lxc --file file.nix`

And given an `attrs.nix` defined as
```
{
  host = import ./file.nix { };
}
```
You could then do `nixos-rebuild-ng build-image --image-variant lxc --file attrs.nix --attr host`.
