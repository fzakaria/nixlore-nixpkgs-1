From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warp-terminal: Doesn't work on Wayland (defaults back to XWayland)
Date: Thu, 27 Mar 2025 13:28:28 +0000
Message-ID: <393675.c2758044054@nixpkgs.nixlore.dev>
In-Reply-To: <393675@nixpkgs.nixlore.dev>
References: <393675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393675#issuecomment-2758044054
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's because of this: https://github.com/NixOS/nixpkgs/blob/35a5901188d7d15cd2ebbb86916551a8ee97a7b6/pkgs/by-name/wa/warp-terminal/package.nix#L20

wayland support is disabled by default, I think that was because it was experimental back then (https://github.com/NixOS/nixpkgs/commit/7dc39246a0076ce09ea8ccca7468f3200004f03b). Maybe we can have a solution like what electron packages use. I'll make a PR tonight.
