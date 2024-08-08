From: "Azeirah" <Azeirah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Thu, 08 Aug 2024 19:52:57 +0000
Message-ID: <268378.c2276546670@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#issuecomment-2276546670
X-GitHub-Login: Azeirah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still being worked on? I would really like to try comfyUI with the recently released FLUX model. I have an AMD 7900xtx, so I need to use rocm.

I set the

```nix
nixpkgs.config.rocmSupport = true
```

Setting.

I'm trying to install this using an overlay. In short, what I did was:

1. Create an overlay file for comfy
```
final: prev: {
  comfyui = (import final.comfyui-preview {
    system = final.system;
    config = final.config;
  }).comfyui;
}
```

2. Add comfyui to my flake's inputs
```
  # ...
  inputs = {
    #...
    comfyui-preview.url = "github:fazo96/nixpkgs/comfyui";
  };

  outputs = { self, nixpkgs, comfyui-preview, ...}@inputs: {
    # ...
    overlays.default = final: prev: {
      comfyui = (import comfyui-preview {
        system = final.system;
        config = final.config;
      }).comfyui;
    };
  }
```

I also added `comfyui` to my `environment.systemPackages`

While installing, I'm getting the following issue:

```bash
$ sudo nixos-rebuild test --flake /etc/nixos#lb-workstation
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
error:
       … while calling the 'head' builtin

         at /nix/store/qmh8bas1qni03drm0lnjas2azh7h87cn-source/lib/attrsets.nix:1575:11:

         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while evaluating the attribute 'value'

         at /nix/store/qmh8bas1qni03drm0lnjas2azh7h87cn-source/lib/modules.nix:821:9:

          820|     in warnDeprecation opt //
          821|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          822|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: 'miopengemm' has been deprecated.
       It is still available for some time as part of rocmPackages_5.
```

I believe rocm was updated to version 6 earlier this year, and I believe this means that rocm 5 support has been dropped in my version of Nixpkgs?
