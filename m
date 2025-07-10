From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: network.target depends on netdev service directly
Date: Thu, 10 Jul 2025 21:26:55 +0000
Message-ID: <421010.c3059161947@nixpkgs.nixlore.dev>
In-Reply-To: <421010@nixpkgs.nixlore.dev>
References: <421010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421010#issuecomment-3059161947
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@clerie I think this PR is right solution to https://github.com/NixOS/nixpkgs/issues/349882: network-setup is supposed to run after the interfaces have come up and does the final touches (set up nameservers, default gateway), however It should not be the *only* cause that makes them appear.

> It will break systems that rely on an interface not existing despite it being configured in the system configuration.

I can't think of any case where one would want this.

I will test this change on my router and report back once I'm confident enough.
