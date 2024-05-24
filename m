From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mealie: allow writing to the data directory
Date: Fri, 24 May 2024 16:43:43 +0000
Message-ID: <309969.c2129974526@nixpkgs.nixlore.dev>
In-Reply-To: <309969@nixpkgs.nixlore.dev>
References: <309969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309969#issuecomment-2129974526
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One issue with this is that there might also be issues down the line when the service's UID/GID changes (which can happen as the user is dynamic!) and mealie will be unable to read or write the files in DATA_DIR.

So this requires a bit more thought. You can get around this by symlinking the directory you want to `/var/lib/private/mealie` and systemd will automatically adjust the ownership. You could do this using `systemd.tmpfiles.rules`. I do this for my impermanence setup. Or you could bind mount.

 An alternative is creating a separate mealie user but this is discouraged.
