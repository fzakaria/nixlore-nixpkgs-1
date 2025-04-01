From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: check if ownership of datadir and config is correct
Date: Tue, 01 Apr 2025 19:04:25 +0000
Message-ID: <379581.c2770428688@nixpkgs.nixlore.dev>
In-Reply-To: <379581@nixpkgs.nixlore.dev>
References: <379581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379581#issuecomment-2770428688
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@provokateurin it's been a while regarding this topic, so if anybody else thinks I'm missing something, please correct me!

See https://github.com/NixOS/nixpkgs/issues/169733#issuecomment-2021621813 & https://github.com/Ma27/nixpkgs/commit/d36c43b72570c8ef25212ba492380918305fa7ce
What happened here is that the symlink to config/override.config.php is dead which seemingly breaks with an error that is not really actionable to an administrator.

This can happen if ownership is wrong. While Nextcloud is fine with stuff just being readable, systemd-tmpfiles insists on the parents being owned by either `nextcloud` or `root` (I didn't find a good resource except for the stuff I documented in the commit linked above on a quick search - but I think I actually read systemd code to understand what was going on instead of any docs) and refuses to do things like updating `override.config.php` if this condition is not met.

Now that I'm thinking of this... maybe it's sufficient to check the `config` directory and let Nextcloud handle the case where `data` is not readable? :thinking:
