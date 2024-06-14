From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xss-lock: warn and exit if DISPLAY unset
Date: Fri, 14 Jun 2024 14:16:58 +0000
Message-ID: <319435.c2168147068@nixpkgs.nixlore.dev>
In-Reply-To: <319435@nixpkgs.nixlore.dev>
References: <319435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319435#issuecomment-2168147068
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a good idea. It generally works but it may pull in services that don't rely on DISPLAY, like the one I wrote below (disable-middle-paste). Also basic.target which is easily filtered out.

But how do we detect that DISPLAY was not exported to systemd from startx?

Another option is to have a "startx-display-check" service that would be created and added whenever startx is enabled. It would fail and display the message. Then xss-lock and all the other services would be left as-is. The message in the startx-display-check can list all of the dependencies of graphical-session that may fail.

```
❯ systemctl --user list-dependencies graphical-session.target
graphical-session.target
○ ├─disable-middle-paste.service
● ├─greenclip.service
● ├─redshift.service
● ├─xss-lock.service
● └─basic.target
●   ├─[...lots of services...]
```
