From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rosetta: Support AOT caching
Date: Mon, 10 Aug 2026 10:28:18 +0000
Message-ID: <330829.c5238959703@nixpkgs.nixlore.dev>
In-Reply-To: <330829@nixpkgs.nixlore.dev>
References: <330829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330829#issuecomment-5238959703
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can trick it into working by flipping it around.   On the host set `VZLinuxRosettaDirectoryShare.CachingOptions = .unixSocket("/var/cache/rosettad/uds/rosetta.sock")`

And set some `UMask`on the systemd unit to make the socket world-readable? hacky
