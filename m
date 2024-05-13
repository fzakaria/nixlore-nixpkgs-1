From: "ivan770" <ivan770@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlay-based `/etc` build is failing when the system timezone is set
Date: Mon, 13 May 2024 01:27:11 +0000
Message-ID: <311125.c2106469160@nixpkgs.nixlore.dev>
In-Reply-To: <311125@nixpkgs.nixlore.dev>
References: <311125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311125#issuecomment-2106469160
X-GitHub-Login: ivan770
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simply replacing `direct-symlink` with `symlink` in the locale module makes the build succeed. `timedatectl` reports the correct timezone, and the `/etc/localtime` symlink correctly points to the selected timezone within the `/etc/zoneinfo`.
