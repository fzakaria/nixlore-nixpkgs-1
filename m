From: "skoove" <skoove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dwarf-fortress: themes not being set correctly
Date: Mon, 24 Mar 2025 06:20:08 +0000
Message-ID: <392637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392637
X-GitHub-Login: skoove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Themes are not being set correctly when using TWBT and a compatible theme


### Steps to reproduce

1. add package with this config
```nix
{ pkgs , ... }:
# dwarf-fortress.nix
{
  home.packages = [
    (pkgs.dwarf-fortress-packages.dwarf-fortress-full.override {
      dfVersion = "0.47.05";
      theme = pkgs.dwarf-fortress-packages.themes.afro-graphics;
      enableIntro = false;
      enableDFHack = true;
      enableTWBT = true;
      enableTruetype = true;
    })
  ];

  nixpkgs.config.permittedInsecurePackages = [
    "SDL_ttf-2.0.11" # wont rebuild df otherwise!
  ];
}
```
2. rebuild
3. start game by running `dfhack`
4. observe twbt errors
5. observe that creatures such as dorfs and cats are not using the themes sprite and instead the ascii srites

### Expected behaviour

The game launces without TWBT errors and the sprites are  correctly set

### Screenshots

![Image](https://github.com/user-attachments/assets/66f692d8-db21-4040-bc72-253cd48ba635)

### Relevant log output

```console
TWBT: data/art/_VanillaDF-24x-Items.png not found
TWBT: data/art/_Items.png not found
TWBT: data/art/_Trees.png not found
TWBT: data/art/_Walls.png not found
TWBT: data/art/_statues.png not found
TWBT: data/art/_AlternateFurniture.png not found
TWBT: data/art/_Furniture2.png not found
TWBT: data/art/_Geology.png not found
TWBT: data/art/_Animation.png not found
TWBT: data/art/_Pedestals.png not found
TWBT: data/art/_Geology2.png not found
TWBT: data/art/_Geology3.png not found
TWBT: data/art/_Geology4.png not found
TWBT: data/art/_Gems.png not found
TWBT: data/art/_Gems2.png not found
TWBT: data/art/_Environment.png not found
TWBT: data/art/_Floors.png not found
TWBT: data/art/_Geology5.png not found
TWBT: data/art/_Mechanics.png not found
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:15:B:GEAR_ASSEMBLY:GearAssembly::Vett21:0
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:42:B:GEAR_ASSEMBLY:GearAssembly::Vett21:18
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:205:B:AXLE_HORIZONTAL:AxleHorizontal::Vett21:1:16:
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:179:B:AXLE_HORIZONTAL:AxleHorizontal::Vett21:2:16:
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:186:B:AXLE_HORIZONTAL:AxleHorizontal::Vett21:16:16:
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:196:B:AXLE_HORIZONTAL:AxleHorizontal::Vett21:17:16:
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:111:B:AXLE_VERTICAL:AxleVertical::Vett21:3:16:
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:9:B:AXLE_VERTICAL:AxleVertical::Vett21:19:16:
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:205:B:WATER_WHEEL:WaterWheel::Vett21:4
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:186:B:WATER_WHEEL:WaterWheel::Vett21:5
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:196:B:WATER_WHEEL:WaterWheel::Vett21:20
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:179:B:WATER_WHEEL:WaterWheel::Vett21:21
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:9:B:WELL:Well::Vett21:6
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:111:B:WELL:Well::Vett21:6
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:186:B:WINDMILL:Windmill::Vett21:7
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:205:B:WINDMILL:Windmill::Vett21:8
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:196:B:WINDMILL:Windmill::Vett21:9
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:79:B:WINDMILL:Windmill::Vett21:22
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:179:B:WINDMILL:Windmill::Vett21:23
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:47:B:WINDMILL:Windmill::Vett21:24
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:92:B:WINDMILL:Windmill::Vett21:25
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:73:B:SUPPORT:Support::Vett21:10
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:220:B::SiegeEngine::Vett21:11
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:223:B::SiegeEngine::Vett21:12
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:205:B::SiegeEngine::Vett21:13
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:181:B::SiegeEngine::Vett21:14
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:8:B::SiegeEngine::Vett21:15
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:221:B::SiegeEngine::Vett21:27
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:186:B::SiegeEngine::Vett21:28
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:222:B::SiegeEngine::Vett21:29
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:198:B::SiegeEngine::Vett21:30
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:177:B::SiegeEngine::Vett21:31
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:92:B::SiegeEngine::Vett21:43
TWBT: no tileset with id Vett21
TWBT: invalid override specification OVERRIDE:208:B::SiegeEngine::Vett21:44

continuing for many many lines then normal output
```

### Additional context

_No response_

### System metadata

~
❯ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.19, NixOS, 25.05 (Warbler), 25.05.20250322.1e5b653`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/fnc4632ncr5k5la19gp2gb255dx8pi9x-source`

### Notify maintainers

@a1russell 
@robbinch 
@roconnor 
@abbradar 
@numinit 
@shazow 
@ncfavier 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/392637
