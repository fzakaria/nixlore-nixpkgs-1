From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Wed, 07 Feb 2024 04:15:52 +0000
Message-ID: <284135.c1931250918@nixpkgs.nixlore.dev>
In-Reply-To: <284135@nixpkgs.nixlore.dev>
References: <284135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284135#issuecomment-1931250918
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I think those are moreso arguments that it should be user's choice. Because it depends on what the user has those specialisations for. For instance, I use specialisations so that every generation comes with a "rescue mode" with `rescue` in the kernel params (which *must* be done with specialisations when using lanzaboote). I would not want those specialisations to be tried until all the mother generations have been exhausted.

And if it's user's choice, we're back to https://github.com/NixOS/nixpkgs/pull/283547. In either case, using `sort-key` like it is here is not the right solution, and we actually need to solve https://github.com/systemd/systemd/issues/31215
