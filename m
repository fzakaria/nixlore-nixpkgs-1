From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: conditionally leave out some upstream units
Date: Wed, 19 Mar 2025 05:40:45 +0000
Message-ID: <374214.r2696980082@nixpkgs.nixlore.dev>
In-Reply-To: <374214@nixpkgs.nixlore.dev>
References: <374214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374214#pullrequestreview-2696980082
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Huh, apparently it does. In fact, [it seems to require openssl too](https://github.com/systemd/systemd/blob/d2ce0db7a7f13fdd1d235b4d83d85bf436b39a2e/units/meson.build#L576-L580), which I suppose isn't surprising.

Frankly, I think this means that we should actually have assertions in `systemd/default.nix` like `assert withTpm2Tss -> withBootloader && withOpenSSL;`, rather than adding conditional logic to these modules.
