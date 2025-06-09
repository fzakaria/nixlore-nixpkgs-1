From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: nextcloud-occ no longer works with envvars
Date: Mon, 09 Jun 2025 16:46:56 +0000
Message-ID: <412675.c2956339185@nixpkgs.nixlore.dev>
In-Reply-To: <412675@nixpkgs.nixlore.dev>
References: <412675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412675#issuecomment-2956339185
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This __only__ ever worked as _nextcloud_ user because the `sudo`-invocation existed before already.

`sudo` clears the env by default. And `systemd-run` creates a transient unit that doesn't inherit the env from the shell, but from its the service manager.
