From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver.windowManager.default Always Prepending "none+"
Date: Wed, 15 May 2024 20:53:56 +0000
Message-ID: <312027.c2113439084@nixpkgs.nixlore.dev>
In-Reply-To: <312027@nixpkgs.nixlore.dev>
References: <312027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312027#issuecomment-2113439084
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not how the option is meant to be used.

Either use:

```nix
services.xserver = {
  desktopManager.default = "lxqt";
  windowManager.default = "metacity";
};
```


Or, since those options are deprecated anyway (which you [should've gotten a warning about already](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/x11/display-managers/default.nix#L418-L428)), use

```nix
services.xserver.displayManager.defaultSession = "lxqt+metacity";
```

as the warning tells you to.
