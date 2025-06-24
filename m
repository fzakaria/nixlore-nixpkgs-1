From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng tries to use the experimental CLI when it shouldn't
Date: Tue, 24 Jun 2025 14:43:38 +0000
Message-ID: <419576.c3000798972@nixpkgs.nixlore.dev>
In-Reply-To: <419576@nixpkgs.nixlore.dev>
References: <419576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419576#issuecomment-3000798972
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually the mistake here is to not pass `FLAKE_FLAGS`. Let me fix this.

> This should probably use nix-copy-closure, like the old implementation did, so that users aren't forced to enable experimental features.

The issue is described here https://github.com/NixOS/nixpkgs/pull/364698. I will add one way to force it to use `nix-copy-closure` if you want with a newer Nix for some reason, but keep in mind that this will call `nix-copy-closure` twice.
