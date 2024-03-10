From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: allow overriding requireSigning/allowAddonSideload on wrapper
Date: Sun, 10 Mar 2024 02:50:14 +0000
Message-ID: <294369.c1987049158@nixpkgs.nixlore.dev>
In-Reply-To: <294369@nixpkgs.nixlore.dev>
References: <294369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294369#issuecomment-1987049158
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR assumes using `.override` on the wrapped Firefox, it seems that `wrapFirefox` as a separate function isn't the same path, which was an oversight on my part. I'll look into fixing that.

The easiest way for it to work now is `pkgs.firefox.override { requireSigning = false; allowAddonSideload = true; }`

(Should be, at the very least.)

Note that because this is a compiler flag, this won't work with Firefox bin, also an oversight on my part. That needs better error handling.
