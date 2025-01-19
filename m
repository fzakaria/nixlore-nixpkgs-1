From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fider: init at 0.24.0
Date: Sun, 19 Jan 2025 11:14:19 +0000
Message-ID: <353346.c2600814179@nixpkgs.nixlore.dev>
In-Reply-To: <353346@nixpkgs.nixlore.dev>
References: <353346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353346#issuecomment-2600814179
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Excellent work, thanks for taking it over, I wonder what was the issue with my initial PR !

The blocking issue you described in https://github.com/getfider/fider/issues/1168 I was able to fix by performing the copy of etc in the installPhase and then patching out the runtime copy (see `0001-disable-etc-copy.patch`).

> You can leave me co-maintainer, I don't mind.

Great, thanks :)

Summary of changes from your PR:

- refactored package to allow easy overrides of version, server, frontend, ...
- fixed the etc copy issue
- added example config to NixOS module options
- added release notes

I think this is ready to go for the initial release. I'll add settings for configuring reverse proxies and for type-checked settings (instead of having to specify everything in `environment` / `environmentFile`) in a follow-up PR.
