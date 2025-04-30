From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: set ozone-platform-hint=auto for wayland
Date: Wed, 30 Apr 2025 21:41:03 +0000
Message-ID: <403005.c2843349442@nixpkgs.nixlore.dev>
In-Reply-To: <403005@nixpkgs.nixlore.dev>
References: <403005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403005#issuecomment-2843349442
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@farnoy the version that broke for you was using `ozone-platform-hint=auto` (it was broken for others as well), the one that worked uses `ozone-platform=x11`.

Cursor changed the underlying window rendering code to add their custom menus and it broke our compatibility. Cursor is, well, cursed.

P.S. Nixos 6.14? That may be your kernel number. What do you get when you run `nix-shell -p nix-info --run "nix-info -m"` ?
