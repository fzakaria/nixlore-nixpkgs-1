From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix appliance-repart-image NixOS VM test
Date: Sat, 27 Jan 2024 22:37:26 +0000
Message-ID: <284174.c1913355481@nixpkgs.nixlore.dev>
In-Reply-To: <284174@nixpkgs.nixlore.dev>
References: <284174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284174#issuecomment-1913355481
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However much I don't like it, I think reducing the sector size to 512 is the only sensible thing we can do. It seems like this a vfat issue. See [this comment](https://github.com/systemd/mkosi/blob/main/mkosi/__init__.py#L2772) in mkosi for background.

I think in this case we should set 512 as the default sector size for the sectorSize option. 4k sector size seems like an optimization that you should only enable if you need it explicitly.
