From: "itzwam" <itzwam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Fetch Flake's default configurationName (Hostname) from targetHost
Date: Thu, 25 Jan 2024 12:38:27 +0000
Message-ID: <283634.c1910119807@nixpkgs.nixlore.dev>
In-Reply-To: <283634@nixpkgs.nixlore.dev>
References: <283634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283634#issuecomment-1910119807
X-GitHub-Login: itzwam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was kinda annoying to specify the configName for each remote targets I wanted to rebuild / switch, then I discovered the hostname detection was a simple read < /proc/sys/kernel/hostname

figured out targetHostCmd always run on the right target host (by SSH-ing or executing locally if targetHost isn't set) so it's a an appropriate solution to replace the local read, maybe someone will provide a better way to implement this, i'm all ears ;)
