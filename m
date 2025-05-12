From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: allow users to exclude packages
Date: Mon, 12 May 2025 19:49:02 +0000
Message-ID: <401159.c2873799655@nixpkgs.nixlore.dev>
In-Reply-To: <401159@nixpkgs.nixlore.dev>
References: <401159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401159#issuecomment-2873799655
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One concern I have with the distinction between core packages and non-core packages is that it's difficult to notice if a core package changed into a non-core one, potentially like the one discussed above (`cosmic-workspaces-epoch`). Is there any way to check for this other than re-doing testing by emptying the core packages list and adding them back one by one until tests don't fail? It seems really tedious otherwise.

I don't think unit tests are the way for checking this. We should just follow whatever crashes the COSMIC Session, for example removing, `cosmic-comp` (or whatever other compositor set), `cosmic-settings-daemon`, `cosmic-notifications`  or `cosmic-panel`, will crash the session. The other packages started by the COSMIC Session, but that won't crash the session would be:

- cosmic-applibrary
- cosmic-launcher
- cosmic-workspaces-epoch
- cosmic-osd
- cosmic-bg
- cosmic-greeter
- cosmic-files
- cosmic-idle
- xdg-desktop-portal-cosmic

I prefer the core packages list to be just the 4 packages that when removed will crash the session, but I am fine with having all of the above too
