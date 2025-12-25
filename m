From: "Triton171" <Triton171@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Thu, 25 Dec 2025 20:00:55 +0000
Message-ID: <278704.c3691706194@nixpkgs.nixlore.dev>
In-Reply-To: <278704@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#issuecomment-3691706194
X-GitHub-Login: Triton171
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased on top of master and made a few changes:
- The backup script is no longer exposed directly, but instead as a systemd service. This was necessary because `nextcloud-occ` has been changed to require either root permissions or a specific systemd service configuration. The restore script hasn't been changed (in my opinion, it's fine for this to require root permissions).
- Added some documentation for the backup module.
- Added myself as a maintainer for the backup module.

Otherwise, the code is essentially unchanged (except for some formatting changes). I'd appreciate any maintainers taking some time to review the latest version and hopefully get it merged. If there is any reason why you'd rather not merge (in its current state), please let me know!
