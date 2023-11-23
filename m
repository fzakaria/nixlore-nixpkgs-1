From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wpa_supplicant: Ensure the generated config isn't world-readable
Date: Thu, 23 Nov 2023 11:01:59 +0000
Message-ID: <267693.c1824228425@nixpkgs.nixlore.dev>
In-Reply-To: <267693@nixpkgs.nixlore.dev>
References: <267693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267693#issuecomment-1824228425
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the solution I offered, setting `UMask` in the systemd unit, and it seems to work:
- the config file is not readable (without root's privileges) as expected;
- the supplicant's control socket has the right permissions, connecting with `wpa_cli` works.

@nagy From what I understood, your main opposition was to mutating `umask` in the script, so I updated the PR with this instead.
