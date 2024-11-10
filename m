From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: Tries to stop transient mount units
Date: Sun, 10 Nov 2024 02:07:07 +0000
Message-ID: <343975.c2466548786@nixpkgs.nixlore.dev>
In-Reply-To: <343975@nixpkgs.nixlore.dev>
References: <343975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343975#issuecomment-2466548786
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it doesn't even try to stop transient mount units. It only stops units that have been removed from `/etc/systemd/system/` or from `fstab`. So the reason the original issue happened was because `/nix/store` had been removed from `fstab`, which is (kind of) technically correct behavior (though I can see we have stuff to avoid doing this to `/` and `/nix`, but not `/nix/store`).
