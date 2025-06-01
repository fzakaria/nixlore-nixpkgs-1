From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinysparql: remove systemd and dbus dependencies
Date: Sun, 01 Jun 2025 17:59:35 +0000
Message-ID: <412935.c2927624785@nixpkgs.nixlore.dev>
In-Reply-To: <412935@nixpkgs.nixlore.dev>
References: <412935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412935#issuecomment-2927624785
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry — I must have been in a hurry to get off the train. I didn't realise `get_variable` could be used with a substitution like that to install to the right prefix.

Yes, that is actually the recommended method according to https://www.bassi.io/articles/2018/03/15/pkg-config-and-paths/. Though it is not currently universally used.

I have been advocating upstream for projects to support that. https://github.com/jtojnar/cmake-snips#concatenating-paths-when-building-pkg-config-files

> There, now setting it. I've removed the platform-conditional disablement, but can put it back if you think that's better.

Having it unconditional sounds good to me. It makes the expression simpler and the files can always be ignored on platforms that do not support them.
