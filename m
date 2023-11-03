From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Enable networkd by default
Date: Fri, 03 Nov 2023 15:06:16 +0000
Message-ID: <264967.c1792610397@nixpkgs.nixlore.dev>
In-Reply-To: <264967@nixpkgs.nixlore.dev>
References: <264967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264967#issuecomment-1792610397
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That should be solved by this PR: `networking.dhcpcd.enable = mkDefeault false;` is set if `networking.useNetworkd = true;` which will be `true` by default with this PR.

I assume you have `systemd.network.enable = true;`, but not `networking.useNetworkd = true;`?
(If not this is something to look into)
