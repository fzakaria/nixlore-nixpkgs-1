From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: 0.73.1 -> 0.74.0
Date: Wed, 20 Dec 2023 18:08:41 +0000
Message-ID: <275007.c1864915036@nixpkgs.nixlore.dev>
In-Reply-To: <275007@nixpkgs.nixlore.dev>
References: <275007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275007#issuecomment-1864915036
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I'd go with the warning. Messing around with the system-wide Postgres (as root nonetheless) is not something I'd see in the scope of this module. The warning is also a bit overkill in my opinion because it'd be irrelevant once the extension has been installed, correct?

I think adding some note to `services.outline.databaseUrl`'s documentation should be enough, since the log errors happen early and are pretty verbose.

However, that does mean that the default config requires manual intervention, which is a bit… meh. So I guess actually adding the extension in Postgres' `postStart` (but only for Outline's database) is probably the best move here.
