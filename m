From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud installation is broken after update to latest unstable
Date: Mon, 11 Mar 2024 11:33:31 +0000
Message-ID: <294588.c1988233656@nixpkgs.nixlore.dev>
In-Reply-To: <294588@nixpkgs.nixlore.dev>
References: <294588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294588#issuecomment-1988233656
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only component I saw having issues was Nextcloud, I only later discovered it was caused by systemd-tmpfiles.

How do the permissions inside `/mnt/data/files/Nextcloud` look like right now?
And which user is `8675309` supposed to be? I thought 65535 is the upper bound?

Seems like systemd-tmpfiles doesn't like it if you try to make such changes if the parent directory isn't owned by root: https://github.com/systemd/systemd/issues/19618
