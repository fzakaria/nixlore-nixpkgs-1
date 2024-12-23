From: "Sporesirius" <Sporesirius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update wooting.rules to add support for 80HE and newer models
Date: Mon, 23 Dec 2024 11:13:45 +0000
Message-ID: <361441.c2559483057@nixpkgs.nixlore.dev>
In-Reply-To: <361441@nixpkgs.nixlore.dev>
References: <361441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361441#issuecomment-2559483057
X-GitHub-Login: Sporesirius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested it with my Wooting 60HE ARM version and seems to be working.
> 
> One behavioral change is that now user DOES NOT need to be in "input" group. Dunno if this is breaking or we want to preserve this?

Hi,
I tested this patch with my Wooting 60HE+, and it works perfectly. I also experienced issues with my Wooting 60HE+ before applying this patch.

Regarding the input group, I didn’t see any clear policy in NixOS about how groups are handled. AFAIK, input isn’t a default group in NixOS. Maybe it would make sense for NixOS to adopt a default group like input, though it’s worth noting that the input group isn’t very relevant these days.

If we do decide to implement a default input group, we might also want to revisit other udev rules. For example, ZSA keyboards currently use the plugdev group.
