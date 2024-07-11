From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor: missing MyFamily option
Date: Thu, 11 Jul 2024 17:21:30 +0000
Message-ID: <325404.c2223487668@nixpkgs.nixlore.dev>
In-Reply-To: <325404@nixpkgs.nixlore.dev>
References: <325404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325404#issuecomment-2223487668
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sa7mon, `services.tor.settings` is a `freeformType` option, you should be able to just set `services.tor.settings.MyFamily = "…";`.

In retrospect it was [not the best idea](https://github.com/NixOS/nixpkgs/pull/314440#issuecomment-2145133671) to hardcode all those settings, most could be removed because `tor -f ${torrc} --verify-config` should be enough to check config mistakes, and maybe even move to build-time, though it may require to remove some settings during the checking.

I'm closing the issue, feel free to reopen it if my answer is wrong or incomplete.
