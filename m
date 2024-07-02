From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: allow logging in via fingerprint
Date: Tue, 02 Jul 2024 14:52:07 +0000
Message-ID: <321591.c2203428411@nixpkgs.nixlore.dev>
In-Reply-To: <321591@nixpkgs.nixlore.dev>
References: <321591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321591#issuecomment-2203428411
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could be related to
> 
> https://github.com/NixOS/nixpkgs/blob/09b3443ecb2c6a897a867ab421ba8234b939d6e3/nixos/modules/services/x11/display-managers/gdm.nix#L324
>
> , could you mkForce it to true and tell us the result?

I do not think that is desirable.

Not exactly sure what would happen but at best, I would expect it to lead to the same behaviour as before (user is not prompted for password until fingerprint auth fails). And at worst, two pam modules would ask for the fingerprint at the same time, which sounds like a fun way to get new bugs.
