From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: fix race between namespace setup and resolvconf
Date: Sun, 13 Oct 2024 18:18:58 +0000
Message-ID: <348305.c2409075020@nixpkgs.nixlore.dev>
In-Reply-To: <348305@nixpkgs.nixlore.dev>
References: <348305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348305#issuecomment-2409075020
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ordering only works on Type=notify, Type=forking and Type=oneshot. It looks to me like resolvconf.service could be a Type=oneshot? Then you're usre that the file exists at the moment it is considered "started up"

Yes, it seems the correct solution. Thank you.

> the /etc directory is secured by user permissions, so it should be safe to just bind ReadWritePaths=/etc?

Yes, but probably then /run/resolvconf would be the next to trigger the error, and I don't think giving access to all of /run is ideal.
