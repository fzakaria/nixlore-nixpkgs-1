From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: interface should be up prior to service finish
Date: Wed, 07 May 2025 10:04:00 +0000
Message-ID: <396399.c2857960799@nixpkgs.nixlore.dev>
In-Reply-To: <396399@nixpkgs.nixlore.dev>
References: <396399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396399#issuecomment-2857960799
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


The wantedBy `network-online.target` is not enough.

During a big rebuild / switch - I had a service fail to come up that is .after `network-online.target` before tailscaled-autoconnect was done - which failed deploy.

I think having the services `after = [ "tailscaled-autoconnect.service" ]` is still going to be required.

The problem being if tailscale and a service that requires it get added to the list of units to restart on activation *while the system is booted* `network-online.target` is still active from the original boot.  So the unit needs to know to start after the device is ready, which is provided by `tailscaled-autoconnect`.
