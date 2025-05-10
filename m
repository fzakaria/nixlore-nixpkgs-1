From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feat: support providing a secret file to frp service
Date: Sat, 10 May 2025 22:39:32 +0000
Message-ID: <391108.c2869183150@nixpkgs.nixlore.dev>
In-Reply-To: <391108@nixpkgs.nixlore.dev>
References: <391108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391108#issuecomment-2869183150
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that there is an alternative solution, which I implemented for `rathole` (which does basically the same thing a `frp` and also uses TOML for configuration). Unlike `frp` it does not support loading files via the configuration so LoadCredential was not a suitable solution , so I had to provide a `services.rathole.credentialsFile` that gets merged with the generated settings in `ExecStartPre` with elevated privileges (note the `+`). I imagine something similar could be done to support merging of fields that native include mechanisms can't handle:

> seems we are partially blocked at least for the use case when we want to use auth.token, the server config doesnt support includes statements. Still possible to provide certs though.

https://github.com/NixOS/nixpkgs/blob/2569d26000cda6f0f634c535afbebb13dde1955b/nixos/modules/services/networking/rathole.nix#L111-L119

This has the benefit of still using `DynamicUser = true`, by working around the need for hard-coding the user with correct permissions for reading the `credentialsFile`, since the actual reading (and merging) of `credentialsFile` gets done as root.

The merging of TOML files itself is done with a little python script: https://github.com/NixOS/nixpkgs/blob/2569d26000cda6f0f634c535afbebb13dde1955b/nixos/modules/services/networking/rathole.nix#L11-L45

The only hacky part of this solution is getting the uid/gid of the DynamicUser. IIRC that hack was from pre-`LoadCredential` era that I yoinked from a systemd issue that I can't seem to find right now.

https://github.com/NixOS/nixpkgs/blob/2f7500238f6e2eafa64fb121b3893c3d6597b3fd/nixos/modules/services/networking/rathole.nix#L114-L115
