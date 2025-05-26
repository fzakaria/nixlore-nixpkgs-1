From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: NixOS
Date: Mon, 26 May 2025 22:25:52 +0000
Message-ID: <405651.c2910707779@nixpkgs.nixlore.dev>
In-Reply-To: <405651@nixpkgs.nixlore.dev>
References: <405651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405651#issuecomment-2910707779
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This shouldn't be closed I think..
>
> I have a rule with `ACTION=="add|change", SUBSYSTEMS="*", ATTRS{type}=="MMC", SUBSYSTEM=="block", ATTR{queue/scheduler}="kyber", ATTR{removable}="0"`, which Nix gets angry about because of `SUBSYSTEMS="*"`, however that is perfectly valid `udev` syntax afaik

No, working as intended.
You only have one `=`, you need two `==`. That is what operator says. `"*"` would be an operand.

Also, can people please start actually reading the spec instead of posting in an old thread? Either `systemd` doesn't implement the spec as written, then this would be a systemd bug. But, way more likely, is user error. As it has happened for the second time now. Please just debug your own stuff....
```sh
$ udevadm verify <(echo 'ACTION=="add|change", SUBSYSTEMS=="*", ATTRS{type}=="MMC", SUBSYSTEM=="block", ATTR{queue/scheduler}="kyber",  ATTR{removable}="0"')

1 udev rules files have been checked.
  Success: 1
  Fail:    0
```
