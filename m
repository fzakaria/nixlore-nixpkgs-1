From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: add option maxCpuCores to limit cpu-usage per backup-job
Date: Sun, 26 May 2024 12:48:02 +0000
Message-ID: <314668.c2132208897@nixpkgs.nixlore.dev>
In-Reply-To: <314668@nixpkgs.nixlore.dev>
References: <314668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314668#issuecomment-2132208897
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had another look - we can't use rcloneConfig here - as it uses `rcloneAttrToConf`:

https://github.com/NixOS/nixpkgs/blob/6d0a40666f1d2db434d270925de91de72bb20003/nixos/modules/services/backup/restic.nix#L315

which prefixes the environment-variables - so maybe it's still the best option or add customEnvironement option?

I know that I could do `systemd.services."restic-backups-${name}".environment` but that's more a hack for me.
