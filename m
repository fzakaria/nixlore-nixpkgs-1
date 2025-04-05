From: "codethief" <codethief@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3: Creates empty folder ~/.config/i3 on bootup, causing ~/.i3 to be ignored
Date: Sat, 05 Apr 2025 16:09:38 +0000
Message-ID: <394083.c2780885249@nixpkgs.nixlore.dev>
In-Reply-To: <394083@nixpkgs.nixlore.dev>
References: <394083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394083#issuecomment-2780885249
X-GitHub-Login: codethief
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz Thanks so much for looking into this! I agree, this should probably be reported upstream then. Should we close the present ticket?

> How are you running your user activation script? If it's a user service, you should consider using a system service to ensure it is run before i3.

My user activation script runs as soon as the user service manager is started, as per https://github.com/chkno/nixpkgs/blob/f260bc33f9aa4915ad03e039731355c684422da7/nixos/modules/system/activation/activation-script.nix#L267 and https://www.man7.org/linux/man-pages/man7/systemd.special.7.html . I'm not sure how I would ensure it runs before i3 gets executed?

For now I chose the following workaround: Instead of setting `services.xserver.windowManager.i3.enable = true` and defining a user activation script, I configure a custom `displayManager.session` which first executes what used to be my user activation script (which puts all my dotfiles in place) and then executes an `~/.xsession` file in my home dir in which I `exec i3`. It looks somewhat similar to https://github.com/NixOS/nixpkgs/issues/177555#issuecomment-1895240117, modulo the user activation script.
