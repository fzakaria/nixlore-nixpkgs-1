From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS with systemd-boot results in "security hole" warnings
Date: Tue, 09 Jan 2024 23:47:09 +0000
Message-ID: <279362.c1883970541@nixpkgs.nixlore.dev>
In-Reply-To: <279362@nixpkgs.nixlore.dev>
References: <279362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279362#issuecomment-1883970541
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the expected workflow is to occasionally potentially using `nixos-generate-config` to overwrite `hardware-configuration.nix` when there's hardware/partition changes, I would recommend adding the setting to `configuration.nix` or another file instead. There's nothing to stop you from sticking this code wherever you want; Nix modules are automatically recursively merged.

```nix
  fileSystems."/boot" = {
    options =  [ "uid=0" "gid=0" "fmask=0077" "dmask=0077" ];
  };
```

But of course, this is just a workaround. Something like this should ideally be setup automatically.
