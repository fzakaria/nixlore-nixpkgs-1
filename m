From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/transmission: fixes #258793
Date: Tue, 05 Dec 2023 16:39:38 +0000
Message-ID: <267319.c1841174733@nixpkgs.nixlore.dev>
In-Reply-To: <267319@nixpkgs.nixlore.dev>
References: <267319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267319#issuecomment-1841174733
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly I can't add much to your reply, the reasoning makes sense, but at the same time the comment from #270637, is what I lean towards.

> [...] These hardening options tend to skew towards making the services barely useable, thanks to systemd-analyze. Instead of https://github.com/NixOS/nixpkgs/pull/267319#discussion_r1407499929. [...]

I don't think systemd-analyze is the golden standard, or should be used for these cases. And using `lib.mkDefault` still hides all the hardening away from the end user, where they'll not know they've stumbled upon a service, which fits the comment from #270637 .

Having a _single_ option which is something like `services.transmission.enableSystemdHardening`, would make it more visible to the user, that hardening is enabled, and would make it much easier to disable, instead of having to throw in 20+ statements, and find their default values. Ie. that it's not able to run in a nixos container, with no real way to just disable the hardening is rather annoying.

That said, I appreciate all the effort you've put into it, I'm just questioning if `systemd-analyze` should be followed, and if there should be a "turn all this off" flag.
