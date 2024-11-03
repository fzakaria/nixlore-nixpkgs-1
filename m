From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/profiles/minimal: remove programs.ssh.setXAuthLocation
Date: Sun, 03 Nov 2024 18:01:06 +0000
Message-ID: <352311.c2453513118@nixpkgs.nixlore.dev>
In-Reply-To: <352311@nixpkgs.nixlore.dev>
References: <352311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352311#issuecomment-2453513118
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option’s default is set as follows:

```nix
    programs.ssh.setXAuthLocation =
      lib.mkDefault (config.services.xserver.enable || config.programs.ssh.forwardX11 == true || config.services.openssh.settings.X11Forwarding);
```

All of those options are set to `false` by default. If `services.xserver.enable` is turned on then it is harmless to turn on `programs.ssh.setXAuthLocation`, and the other two require `programs.ssh.setXAuthLocation` to be set. Therefore, this line should simply be removed entirely.
