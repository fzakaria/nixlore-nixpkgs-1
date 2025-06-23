From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lasuite-meet: init
Date: Mon, 23 Jun 2025 12:34:19 +0000
Message-ID: <407742.c2996326766@nixpkgs.nixlore.dev>
In-Reply-To: <407742@nixpkgs.nixlore.dev>
References: <407742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407742#issuecomment-2996326766
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > My config is here: https://gitlab.com/K900/nix/-/blob/master/machines/miyuki/meet.nix?ref_type=heads
> > For not redirecting to OIDC, you want `FRONTEND_IS_SILENT_LOGING_ENABLED = "0";` (sic!, typo should be fixed in the next release). No issues with Livekit that I can see.
> 
> OK thanks! I'll investigate more on this livekit issue. (but maybe an issue with my configuration?)

After a lot of investigation, I found the issue, which was an issue with my networking configuration (ipv4/ipv6 NAT or something like that) and not using STUN servers (you have to explicitly say to livekit to use the STUN servers!)

So it was not a problem with this module :)
