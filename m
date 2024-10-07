From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-driver: fix eval on Nix 2.3
Date: Mon, 07 Oct 2024 15:48:40 +0000
Message-ID: <347114.c2397296839@nixpkgs.nixlore.dev>
In-Reply-To: <347114@nixpkgs.nixlore.dev>
References: <347114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347114#issuecomment-2397296839
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In this case we can probably make an exception, but eventually I don't think we should hold back using newer features if they benefit in nixpkgs.

It's shocking how few new features are accidentally used -- the backwards compatibility is quite good, massive kudos to the Nix and Lix teams for this. The last PR of this sort was #329212 in July, and just like this one, was trivial to spot and remediate.

The day will obviously come when `nixVersions.minimum` is raised to some newer version of Nix. Before that, let's keep the compatibility, especially if it doesn't have a big maintenance burden -- which, based on the evidence and the Nixpkgs-wide test that `nixpkgs-vet` uses, is quite low!
