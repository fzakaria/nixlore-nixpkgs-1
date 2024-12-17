From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinchflat: init at 2025.3.17, nixos/pinchflat: init
Date: Tue, 17 Dec 2024 00:02:19 +0000
Message-ID: <364135.c2547185083@nixpkgs.nixlore.dev>
In-Reply-To: <364135@nixpkgs.nixlore.dev>
References: <364135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364135#issuecomment-2547185083
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note I ran into an error when setting extraConfig:
```nix
error: attribute 'toString' missing
at /home/nixos/nixpkgs/nixos/modules/services/misc/pinchflat.nix:131:70:
   130|           "PHX_SERVER=true"
   131|         ] ++ lib.attrValues (lib.mapAttrs (name: value: name + "=" + lib.toString value) cfg.extraConfig);
      |                                                                      ^
   132|         EnvironmentFile = lib.optional (cfg.secretsFile != null) cfg.secretsFile;
```

I changed the value via 
```nix
services.pinchflat.extraConfig = {
  LOG_LEVEL = "info";
}
```
as suggested in ```man configuration.nix```

However I was able to make this work by modifying ```nixos/modules/services/misc/pinchflat.nix``` line 131
from
```nix
] ++ lib.attrValues (lib.mapAttrs (name: value: name + "=" + lib.toString value) cfg.extraConfig); 
```
to
```nix
] ++ lib.attrValues (lib.mapAttrs (name: value: name + "=" + builtins.toString value) cfg.extraConfig); 
```
