From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: set dontCheckForBrokenSymlinks
Date: Thu, 23 Jan 2025 22:26:17 +0000
Message-ID: <376218.c2611142155@nixpkgs.nixlore.dev>
In-Reply-To: <376218@nixpkgs.nixlore.dev>
References: <376218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376218#issuecomment-2611142155
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, this is actually not the right fix. In this case, this broken symlink (to `/etc/environment`) is intentional by systemd. The symlink is created as a backward compat to the environment.d tooling (see the bottom of https://www.freedesktop.org/software/systemd/man/latest/environment.d.html#Description). So in the sandbox, the symlink would be broken, but at runtime it might not be. Stock NixOS does not populate `/etc/environment`, however users would be free to do this, so we should not break that and go against what is stated in the official documentation.
