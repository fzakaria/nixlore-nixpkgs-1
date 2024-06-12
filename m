From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mealie: allow writing to the data directory
Date: Wed, 12 Jun 2024 19:06:40 +0000
Message-ID: <309969.c2163720981@nixpkgs.nixlore.dev>
In-Reply-To: <309969@nixpkgs.nixlore.dev>
References: <309969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309969#issuecomment-2163720981
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the simplest/best way would just be to have `DynamicUser = mkForce false;` and add/create the relevant user/group for the service in _your own_ configuration.

This is quite a niche problem. I can't really identify a need to share `DATA_DIR` (unlike, say, Jellyfin, Sonarr, and Radarr which should _probably_ all share the same folders and use the same group/user to access them). IMO the module should be kept simple and use `DynamicUser`.
