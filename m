From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] moonraker (and friends): update, wire up klipper-estimator analysis support
Date: Tue, 10 Jun 2025 23:00:13 +0000
Message-ID: <382068.c2960771032@nixpkgs.nixlore.dev>
In-Reply-To: <382068@nixpkgs.nixlore.dev>
References: <382068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382068#issuecomment-2960771032
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the same issue as @TheStachelfisch. I seem to have fixed it (at least temporarily) using `chown` and `chgrp` recursively on the Moonraker `stateDir`, then running a system rebuild that forced a rebuild of this service. I then reran the `chown` and `chgrp` commands to change ownership of the symlink to the executable. I'm not sure what is wrong here, but [this line](https://github.com/NixOS/nixpkgs/blob/a2df2a3c919cab13382fbf78c8f4fa9f506b365a/nixos/modules/services/misc/moonraker.nix#L181) does not seem to be creating these as owned by the configured user and group? I'm not sure this workaround will last, or if the symlink's ownership will get changed each time the system is rebuilt...
