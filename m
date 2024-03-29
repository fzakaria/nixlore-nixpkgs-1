From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: add `extraConfig` / `extraScripts` options for WirePlumber 0.5
Date: Fri, 29 Mar 2024 00:32:28 +0000
Message-ID: <292115.c2026387024@nixpkgs.nixlore.dev>
In-Reply-To: <292115@nixpkgs.nixlore.dev>
References: <292115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292115#issuecomment-2026387024
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed the implementation of `extraConfig`, `extraScripts`, and `configPackages` to now use the generated config env package in the `XDG_DATA_DIRS` variable of the WirePlumber service. This way `environment.etc` isn't used at all. Putting distro provided configuration / script files into `XDG_DATA_DIRS` also seems to be the currently recommended approach. I'm not sure if this would have been possible with WirePlumber 0.4, but this way we should cause almost no breakage for people upgrading from 23.11 to 24.05 (beyond that caused by the configuration format change).

I've tested that configuration is picked up by WirePlumber with the LDAC quality example form `extraConfig`. Scripts are picked up as well, which I tested with the following component and script definitions:
```nix
{
  services.pipewire.wireplumber = {
    extraConfig = {
      "test-script-component" = {
        "wireplumber.components" = [{
          name = "test-script.lua";
          type = "script/lua";
          provides = "custom.test-script";
        }];
        "wireplumber.profiles".main."custom.test-script" = "required";
      };
    };
    extraScripts = {
      "test-script" = ''
        print("Hello, world!")
      '';
    };
  };
}
```
This successfully prints "Hello, world!" in the WirePlumber log.

I still have to tweak the implementation a bit so that scripts can not only be directly in `scripts/`, but also in subdirectories, and then this should ready for real this time. I'll squash the commits at that point.
