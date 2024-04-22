From: "HirschBerge" <HirschBerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: enabled wayland support
Date: Mon, 22 Apr 2024 15:00:56 +0000
Message-ID: <301944.c2069786756@nixpkgs.nixlore.dev>
In-Reply-To: <301944@nixpkgs.nixlore.dev>
References: <301944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301944#issuecomment-2069786756
X-GitHub-Login: HirschBerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any reason this is still not accepted? I would like to use warp-terminal again...

Correction: Use warp-terminal without workarounds again

If anyone else sees this, i just throw in
```
  environment = {
    sessionVariables = {
      HOME_MANAGER_BACKUP_EXT = "backup";
      FLAKE = "/home/${username}/.dotfiles";
     # NOTE: The below works around wayland in warp term
      WARP_ENABLE_WAYLAND = 1;
      LD_LIBRARY_PATH = "${pkgs.wayland}/lib";
    };
...
}
```
To my `configuration.nix`
