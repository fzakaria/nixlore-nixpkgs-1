From: "JulesdeCube" <JulesdeCube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redis: allow to move the state directory
Date: Wed, 19 Jun 2024 22:13:04 +0000
Message-ID: <320607.c2179515330@nixpkgs.nixlore.dev>
In-Reply-To: <320607@nixpkgs.nixlore.dev>
References: <320607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320607#issuecomment-2179515330
X-GitHub-Login: JulesdeCube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > this limit the placement of directory under /var/lib.
> 
> What about using a bind mount on top of /var/lib/STATE_DIRECTORY? Doesn't that work and is simpler (works for all services without NixOS module changes)?

You can´t use a bind mount because the `/var/lib/STATE_DIRECTORY` directory is created at run time by systemd `StateDirectory` directive therefore the bind mount will fail as the target and propably source directory (example `/data/redis`) didn´t exist. furthermore with a bind mount mounting you can´t specify permission and ownership.
