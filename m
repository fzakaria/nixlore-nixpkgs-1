From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bottles: Can't switch from "Library" to "Bottles" tab because `ca.desrt.dconf` dbus service is missing
Date: Fri, 24 May 2024 22:13:30 +0000
Message-ID: <270565.c2130431381@nixpkgs.nixlore.dev>
In-Reply-To: <270565@nixpkgs.nixlore.dev>
References: <270565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270565#issuecomment-2130431381
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is impossible to assert this in a package.

Something that could be done is to create an option `programs.bottle.enable` that also enables Dconf[^1], but:
- It would be overkill (IMO), since enabling Dconf would be (almost) the _only_ thing it does, and it is very likely to be enabled already.
- Nothing can "force" the user to use the option instead of the package directly (see #222431).

[^1]: And install vkBasalt, currently the toggle for it is always visible, but it doesn't do anything if it isn't installed in `environment.systemPackages`.
