From: "ninjack-dev" <ninjack-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kanata: Improper permissions to access config file in user directory
Date: Tue, 06 May 2025 19:06:18 +0000
Message-ID: <404687.c2855629327@nixpkgs.nixlore.dev>
In-Reply-To: <404687@nixpkgs.nixlore.dev>
References: <404687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404687#issuecomment-2855629327
X-GitHub-Login: ninjack-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the issue report.
> 
> I do not feel like adding more complexity to the module to support this use case, especially when supporting this means going against best practices of NixOS modules.
> 
> BTW, I see you set `configFile` and `devices` at the same time. When `configFile` is set, all other options of `services.kanata` have no effect. This is mentioned in the `description` of `configFile`. See also [#375065 (comment)](https://github.com/NixOS/nixpkgs/issues/375065#issuecomment-2600947097).

Understood. In that case, what's the recommended place to put a configuration file? It may be worth mentioning that in the `configFile` description, as most users will likely assume that a `~/.config` path is appropriate. Otherwise, yeah, added complexity would be needed to turn this into a proper user service with Udev rules.
