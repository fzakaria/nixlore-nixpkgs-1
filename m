From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/klipper: preserve SAVE_CONFIG for nixos-managed config
Date: Fri, 02 May 2025 09:26:36 +0000
Message-ID: <370704.c2846779160@nixpkgs.nixlore.dev>
In-Reply-To: <370704@nixpkgs.nixlore.dev>
References: <370704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370704#issuecomment-2846779160
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change breaks on an edge case on my machine. My config is as follows:
> 
> ```
>     klipper = {
>       enable = true;
>       package = pinned-klipper;
>       configFile = "/var/lib/klipper/config/printer.cfg";
>       logFile = "/var/lib/klipper/log/klipper.log";
>       user = "klipper";
>       group = "klipper";
>     };
> ```
> 
> Notice that since the default directory for `configDir` is `/var/lib/klipper`, the copies of the config file are getting saved in the wrong location, and restarting from Mainsail seems to fail to load changes. It may be something else in my setup, but this might warrant a closer look?

Hm, moonraker is often acting weird if not launched from the same user as klipper. Do you have a full configuration available?
