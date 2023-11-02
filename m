From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Enable networkd by default
Date: Thu, 02 Nov 2023 14:46:12 +0000
Message-ID: <264967.c1790875098@nixpkgs.nixlore.dev>
In-Reply-To: <264967@nixpkgs.nixlore.dev>
References: <264967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264967#issuecomment-1790875098
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re "Talk about useDHCP and anyInterface some more -- do the defaults make sense?": [the change that was made in the previous PR](https://github.com/NixOS/nixpkgs/pull/202488/files#diff-aa815d5ee846bd84741aa58cd316f5d8c189cd1b566f8525576d6f19ae2747b8) is now in `master` since #258345. Apparently this is what upstream suggests and there's no way with systemd 254 to avoid a timeout of wait-online if no RequiredForOnline ifs are up.

The behavior may not be much of an issue with #258680 being merged (`network-online.target` doesn't depend on `multi-user.target` anymore with it), so the system should boot up properly even with no ifs available.
