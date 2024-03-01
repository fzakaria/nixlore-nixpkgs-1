From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Fri, 01 Mar 2024 07:01:50 +0000
Message-ID: <282377.c1972620077@nixpkgs.nixlore.dev>
In-Reply-To: <282377@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#issuecomment-1972620077
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@budimanjojo I'd be very happy to edit the wiki article for the new options. Do you think it would be good to edit it for the current state (`configPackages` only), maybe with a warning that `extraConfig` is coming and edit it again once #292115 lands?

@Chobbes Currently you have to create a nix store path/package which contains your WirePlumber config at `<store-path>/share/wireplumber/<...>`:
```nix
services.pipewire.wireplumber.configPackages = [
  (pkgs.writeTextDir "share/wireplumber/main.lua.d/12-your-config-name-here.lua" ''
    -- Here you can put your Lua config
  '');
]
```
or if you have a lua file next to your NixOS config:
```nix
services.pipewire.wireplumber.configPackages = [
  (pkgs.writeTextDir
    "share/wireplumber/main.lua.d/12-your-config-name-here.lua"
    (builtins.readFile ./12-your-config-name-here.lua)
  );
]
```
`configPackages` will pick up everything in `share/wireplumber` of the store paths it is given and link that to `/etc/wireplumber`.

That will stay the same even with #292115, except that will also add `extraConfig`, `extraLuaConfig`, and `extraScripts` options. With those the above would look like such:
```nix
services.pipewire.wireplumber.extraLuaConfig.main."12-your-config-name-here" = ''
  -- Here you can put your Lua config
'';
```
Which will create and link a file `12-your-config-name-here.lua` into `/etc/wireplumber/main.lua.d/` alongside everything else provided by `configPackages` or other configs/scripts provided to `extra<...>` options.

You're right about the option path currently being incorrect btw, that is fixed by #292326, which should reach nixos-unstable in the near future.
