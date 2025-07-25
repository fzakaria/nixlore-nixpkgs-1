From: "valpackett" <valpackett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uki: add bootspec extension
Date: Fri, 25 Jul 2025 07:59:17 +0000
Message-ID: <413434.c3116804143@nixpkgs.nixlore.dev>
In-Reply-To: <413434@nixpkgs.nixlore.dev>
References: <413434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413434#issuecomment-3116804143
X-GitHub-Login: valpackett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, so the bootspec stuff for the regular conf refers to the toplevel with [`placeholder "out"`](https://github.com/NixOS/nixpkgs/blob/1b06ed2f9ab47e27e3e1492c00f6ebd53d9b221a/nixos/modules/system/activation/bootspec.nix#L61), and it lives in the toplevel because it's a nixos module so it'll be the actual toplevel `out`, IIUC. ~~`uki.nix` is also a nixos module so it should be changed to do~~

```nix
  boot.uki.settings.UKI = {
    # no config.system.build.toplevel!!
    Cmdline = lib.mkOptionDefault "init=${placeholder "out"}/init ${toString config.boot.kernelParams}";
  };
```

(without `lib.mkOptionDefault` when just doing the same in a custom config)

**UPD**: welp, the resulting placeholder is for `-ukify.conf/` actually..
