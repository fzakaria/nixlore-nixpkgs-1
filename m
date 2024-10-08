From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomanagedocker: init at 1.4
Date: Tue, 08 Oct 2024 20:55:17 +0000
Message-ID: <347300.r2355519841@nixpkgs.nixlore.dev>
In-Reply-To: <347300@nixpkgs.nixlore.dev>
References: <347300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347300#pullrequestreview-2355519841
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Excellent work; thank you for addressing this so quickly! Here are some optional recommendations for your continued maintenance of this derivation: (for future PRs)

1. Add the `passthru.updateScript = nix-update-script { };` attribute, so @r-ryantm can reliably pick up updates to this package. The bot will create update pull requests for you, and as a maintainer, you'll be able to commit those automated updates into the repo by calling the @NixOS/nixpkgs-merge-bot.
2. Add automated testing for the package. A low-hanging fruit is the trivial [`versioncheckhook`](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook), which tests that you're actually building the right version. You may also want to build a TUI package testing suite like [`nano`'s](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/nano/test-with-expect.nix), or a full on NixOS virtual machine, as [described in the manual](https://nixos.org/manual/nixos/stable/index.html#sec-nixos-tests).

---

Result of `nixpkgs-review pr 347300` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gomanagedocker

Reviewed-by: SigmaSquadron <SigmaSquadron@users.noreply.github.com>
