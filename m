From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu: cannot set modified EDID binaries. "Requesting EDID firmware ... failed (err=-2)"
Date: Tue, 09 Jan 2024 08:36:02 +0000
Message-ID: <279739.c1882618248@nixpkgs.nixlore.dev>
In-Reply-To: <279739@nixpkgs.nixlore.dev>
References: <279739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279739#issuecomment-1882618248
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure it is the same issue, but I had to resort to some ugly hacks that I had no time to straigthen out:
https://github.com/nazarewk-iac/nix-configs/blob/48e93a44b9cca863868294db38036d3debd980da/modules/hardware/edid/default.nix

I'm on full-amd (CPU & GPU) myself and at the end got it to work just fine eventually.

As far as I remember I had 2 issues:
1. `hardware.firmware` gets compressed by default and it cannot be loaded because of that
2. `hardware.firmware` does not make `/lib/firmware/edid` available to the `initrd`, this is most likely your issue

I think this is the critical part to fix point 2
```nix
    # TODO: remove this "fix" at some point?
    #   see https://github.com/NixOS/nixpkgs/blob/5e4c2ada4fcd54b99d56d7bd62f384511a7e2593/nixos/modules/system/boot/systemd/initrd.nix#L383-L385
    boot.initrd.systemd.contents."/lib/firmware".source =
      let
        # "/lib/modules".source = "${modulesClosure}/lib/modules";
        modulesClosure = lib.strings.removeSuffix "/lib/modules" config.boot.initrd.systemd.contents."/lib/modules".source;

        joined = pkgs.symlinkJoin {
          name = "kdn-initrd-firmware";
          paths = [ modulesClosure generated ];
        };
      in
      lib.mkForce "${joined}/lib/firmware";
```
