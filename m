From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xss-lock: warn and exit if DISPLAY unset
Date: Fri, 14 Jun 2024 14:30:21 +0000
Message-ID: <319435.c2168171478@nixpkgs.nixlore.dev>
In-Reply-To: <319435@nixpkgs.nixlore.dev>
References: <319435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319435#issuecomment-2168171478
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But how do we detect that DISPLAY was not exported to systemd from startx?

With the existing preStart check.

> Another option is to have a "startx-display-check" service that would be created and added whenever startx is enabled. It would fail and display the message.

Yes, I also thought about this. It looks cleaner, but the problem is the error message may not so evident.
I think the failure would only be visible from `systemctl --user status`, right?
