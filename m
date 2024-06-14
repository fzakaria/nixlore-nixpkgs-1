From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xss-lock: warn and exit if DISPLAY unset
Date: Fri, 14 Jun 2024 20:01:12 +0000
Message-ID: <319435.c2168679116@nixpkgs.nixlore.dev>
In-Reply-To: <319435@nixpkgs.nixlore.dev>
References: <319435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319435#issuecomment-2168679116
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But how do we detect that DISPLAY was not exported to systemd from startx?
> 
> With the existing preStart check.

Sorry, I don't follow: There isn't a startx service is there? Which service would the preStart check go in?

> > Another option is to have a "startx-display-check" service that would be created and added whenever startx is enabled. It would fail and display the message.
> 
> Yes, I also thought about this. It looks cleaner, but the problem is the error message may not so evident. I think the failure would only be visible from `systemctl --user status`, right?

As far as I know, it would only be available in systemctl --user status. Agree it is less obvious there.

If the check does live in the startx startup flow somewhere, it should have a variable to ignore/override the check so the user can get X running again once the message has been delivered (even though the affected services would still be unavailable until the DISPLAY issue is fixed).
