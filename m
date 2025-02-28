From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.mealie: Unstable mealie fails to start up with alembic path missing
Date: Fri, 28 Feb 2025 09:13:35 +0000
Message-ID: <385271.c2690121849@nixpkgs.nixlore.dev>
In-Reply-To: <385271@nixpkgs.nixlore.dev>
References: <385271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385271#issuecomment-2690121849
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make sure that a problem like this doesn't arise in the future, make sure to use the module from the same version that you're pulling the package from.

```nix
imports = [ (nixos-unstable + /nixos/modules/services/web-apps/mealie.nix) ];

disabledModules = [ "services/web-apps/mealie.nix" ];
```
