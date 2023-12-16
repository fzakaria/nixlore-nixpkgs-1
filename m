From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: properly escape arguments to psql in init-db script
Date: Sat, 16 Dec 2023 13:57:14 +0000
Message-ID: <274556.r1785181574@nixpkgs.nixlore.dev>
In-Reply-To: <274556@nixpkgs.nixlore.dev>
References: <274556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274556#pullrequestreview-1785181574
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second thought: Couldn't we just put then all env vars except for `PGPASSWORD` into `systemd.services.mastodon-init-db.environment` conditionally? I'd prefer this over setting it in the script.
