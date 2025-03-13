From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/update: Capture stdout in failure logs
Date: Thu, 13 Mar 2025 12:20:48 +0000
Message-ID: <389336.c2721070383@nixpkgs.nixlore.dev>
In-Reply-To: <389336@nixpkgs.nixlore.dev>
References: <389336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389336#issuecomment-2721070383
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Piping stderr into stdout would break the commit feature, where update scripts are expected to output JSON to stdout.

I suppose we could limit this to packages that don't use "commit", but that feels messy.

> I would suggest redirecting stdout to stderr in the update script if the script is abusing stdout, rather than doing that in update.nix.

I'll take a look at this, but I suspect there are quite a few update scripts with this problem.

> We could also keep separate log files for stdout/err

We could do this since we're buffering both outputs anyway.  That was actually my first attempt, but I was worried about changing the names of the log files, in case something depends on it.
