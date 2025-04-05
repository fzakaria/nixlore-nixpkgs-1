From: "gradientvera" <gradientvera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-station-14-launcher: 0.29.1 -> 0.31.0
Date: Sat, 05 Apr 2025 19:20:42 +0000
Message-ID: <373410.c2781051335@nixpkgs.nixlore.dev>
In-Reply-To: <373410@nixpkgs.nixlore.dev>
References: <373410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373410#issuecomment-2781051335
X-GitHub-Login: gradientvera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't follow?

The default.nix file builds a FHS environment that copies the soundfont to the path that RobustToolbox expects, and then runs the launcher with it.

Because you made the actual space station 14 package use the ROBUST_SOUNDFONT_OVERRIDE var to set the soundfont path, this FHS environment wrapper is not needed anymore.

So basically, you can now remove the default.nix file and then rename space-station-14-launcher.nix to default.nix
