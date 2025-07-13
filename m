From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: remove propagated-build-inputs when static
Date: Sun, 13 Jul 2025 13:34:13 +0000
Message-ID: <411293.r3014162310@nixpkgs.nixlore.dev>
In-Reply-To: <411293@nixpkgs.nixlore.dev>
References: <411293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411293#pullrequestreview-3014162310
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Do I understand correctly that this hack is only relevant for the executables, i.e. the `nix-cli` component?

If so, we should restrict it to the derivations where the hack is actually needed, and `mkMesonExecutable` seems like a good approximation of that. It's the one responsible for `nix-cli`.

I've tested this with x86_64-linux, `pkgsStatic.nixVersions.nix_2_29`, and the same kind of `nix-store -q --tree` gets produced, but please confirm.
