From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-initrd: use closureInfo again
Date: Mon, 27 Jan 2025 13:28:27 +0000
Message-ID: <372931.r2575439057@nixpkgs.nixlore.dev>
In-Reply-To: <372931@nixpkgs.nixlore.dev>
References: <372931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372931#pullrequestreview-2575439057
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sad to report that you've triggered the following bug in Nix:

- https://github.com/NixOS/nix/issues/11503

For details, read:

- https://github.com/NixOS/nixpkgs/pull/369694

To show this, run the `nixosTests.installer.simple` test. With this PR, it fails with an inscrutable `curl` error (per the bug).

How to fix? I think it's something like:

- https://github.com/NixOS/nixpkgs/pull/369151#issuecomment-2565287615

But I don't see the line that's triggering the bug immediately.
