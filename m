From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipewire not applying extra config after upgrade
Date: Fri, 22 Mar 2024 21:50:59 +0000
Message-ID: <298158.c2015986500@nixpkgs.nixlore.dev>
In-Reply-To: <298158@nixpkgs.nixlore.dev>
References: <298158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298158#issuecomment-2015986500
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bit of an issue with how PipeWire has dotted attribute names. They way you translated the config into a nix attrset creates nested objects whereas PipeWire expects flat ones:
```json
{
  "context": {
    "objects": [
      {
        "args": {
          "audio": {
            "position": "FL,FR"
          },
          "factory": {
            "name": "support.null-audio-sink"
          },
          "media": {
            "class": "Audio/Sink"
          },
          "node": {
            "description": "Output for OBS",
            "name": "OBS-only"
          }
        },
        "factory": "adapter"
      }
    ]
  }
}
```

To get what you'd want, you'd have to use the following:
```nix
services.pipewire.extraConfig.pipewire = {
  "10-obs-only-sink" = {
    "context.objects" = [
      {
        factory = "adapter";
        args = {
          "factory.name"     = "support.null-audio-sink";
          "node.name"        = "OBS-only";
          "media.class"      = "Audio/Sink";
          "node.description" = "Output for OBS";
          "audio.position"   = "FL,FR";
        };
      }
    ];
  };
};
```

Perhaps `extraConfig` would be better off just taking strings after all. I'm not sure a warning in the description would be enough to prevent confusion when people convert their configs to nix attrsets, though I can write something about this in the NixOS wiki and perhaps extend the description of the option. @K900 what do you think about that?
