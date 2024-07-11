From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/fcgiwrap: refactor to fix permissions
Date: Thu, 11 Jul 2024 19:42:14 +0000
Message-ID: <318599.c2223740696@nixpkgs.nixlore.dev>
In-Reply-To: <318599@nixpkgs.nixlore.dev>
References: <318599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318599#issuecomment-2223740696
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Assuming the threat model of everyone by concluding that a LPE to is a very small threat [..] not something that should be done at a distro level

@LeSuisse I didn't say "everybody", I said "lots of servers are set up such that LPE is a very small threat". Most servers I've encountered in industry in the last 10 years were not "multi UNIX user systems" where multiple humans SSH in. So LPE is _usually_ a danger of risk escalation from one already-compromised service to root. But of course true multi-user systems still exist, e.g. universities often have them.

My point is that a distro should not assume that users prefer their services being turned off over continuing running with a bug that may or may not be a real risk for them. The users should decide that.

(Of course the distro should automatically deploy any straightforward fixes; here we're talking only about the situation where you have to pick between turning the service off or keeping it running bugged.)

I also want to point out that turning the service off explicitly is the only thing NixOS could do for a backwards-incompatible change. Because just inserting `throw` would make evaluation fail, but that keeps existing services running (and thus brings no security fix but turns off other updates).

> I'm also a bit puzzled by the fact the described scenario assumes people will not notice a failure in the auto-upgrade mechanism but they will notice an advisory.

Can I configure [`system.autoUpgrade`](https://search.nixos.org/options?channel=24.05&from=0&size=50&sort=relevance&type=packages&query=autoUpgrade) easily to notify me about failures?

For the advisories, all I need to do is to click the bell icon on https://discourse.nixos.org/c/announcements/security/56, very easy and convenient:

![image](https://github.com/user-attachments/assets/45484242-31d5-44b8-9d84-6d562289d257)
