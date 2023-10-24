From: "sysvinit" <sysvinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: restart mailman service on failure
Date: Tue, 24 Oct 2023 10:38:05 +0000
Message-ID: <261770.c1776957510@nixpkgs.nixlore.dev>
In-Reply-To: <261770@nixpkgs.nixlore.dev>
References: <261770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261770#issuecomment-1776957510
X-GitHub-Login: sysvinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sounds like something a bit bigger than the current one would be a good start, no? Some multiple of it?

Increasing the timeout would probably avoid this specific issue on the specific host where it occurs, however `$employer` runs a few different mailman hosts, and they all have differences in configuration as circumstances require -- I presume the timeout allowances vary between different hosts, given that this particular problem only shows up on some hosts and not others.

Aside from that specific issue, services failing and not recovering isn't great from an automation standpoint. It would be nice if the mailman service were able to recover from other transient errors on its own without requiring manual intervention (which might not be readily available if something happens e.g. in the middle of the night), and it would also make the service a bit more resilient against other problems on the same system which affect mailman (e.g. recovering from an OOM situation caused by another process).

(For what it's worth, the `systemd.service(5)` manual page says this about the `Restart=` option:

> Setting this to on-failure is the recommended choice for long-running services, in order to increase reliability by attempting automatic recovery from errors. For services that shall be able to terminate on their own choice (and avoid immediate restarting), on-abnormal is an alternative choice.

)
