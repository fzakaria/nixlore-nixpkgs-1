From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yt-dlp: move to by-name, add curl impersonation support
Date: Mon, 22 Jul 2024 15:01:27 +0000
Message-ID: <329015.c2243179405@nixpkgs.nixlore.dev>
In-Reply-To: <329015@nixpkgs.nixlore.dev>
References: <329015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329015#issuecomment-2243179405
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This uses the wrong curl-impersonate code. Nixpkgs [points](https://github.com/NixOS/nixpkgs/blob/87a80cdaf9c0bf2544fdf410b8177ccad048469c/pkgs/tools/networking/curl-impersonate/default.nix#L35) to this repo https://github.com/lwthiker/curl-impersonate  But yt-dlp [points](https://github.com/yt-dlp/yt-dlp#impersonation) to this repository: https://github.com/yifeikong/curl-impersonate.

This will produce runtime failures since the older code does not have the newer browser targets that yt-dlp requires.
