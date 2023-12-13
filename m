From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-channel: do not set empty nix-path when disabling channels
Date: Wed, 13 Dec 2023 17:55:49 +0000
Message-ID: <273170.r1780197755@nixpkgs.nixlore.dev>
In-Reply-To: <273170@nixpkgs.nixlore.dev>
References: <273170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273170#pullrequestreview-1780197755
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I see two ways to move this forward without breaking users' expectations.

- Either print a clear warning in the activation script if the channel data still exists in `/nix/var/...` and can therefore still be found by Nix,
- or make this an explicit opt-in: add an option such as `nix.dontUnsetNixPath`.

In the latter case, we can deprecate the option when the root cause has been solved in Nix.
- https://github.com/NixOS/nix/issues/9574
