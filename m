From: "yangm97" <yangm97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Branch `nixpkgs-25.05-darwin` use 25.11 version while build
Date: Sun, 27 Jul 2025 01:12:33 +0000
Message-ID: <409677.c3123685997@nixpkgs.nixlore.dev>
In-Reply-To: <409677@nixpkgs.nixlore.dev>
References: <409677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409677#issuecomment-3123685997
X-GitHub-Login: yangm97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a real bug affecting the 25.05 series of branches as of now, perhaps due some backport PR from 25.11 being improperly merged. 

I have tested `nixos-25.05`, `nixpkgs-25.05-darwin` and `release-25.05`, all of which reported as being 25.11. 

As a sanity check I've also tried `nixos-24.05` which gets properly detected as being 24.05, so the issue was not caused by neither user error nor bugs downstream (as we can see, the nixpkgs version detection from both nix-darwin and home-manager is working fine).

I've attached a flake.lock for reference https://gist.github.com/yangm97/525faa0f27821d0eb4440bce4b84a447

EDIT: sorry if I sounded bitter but the bug stands exactly as described, I'll investigate further.
