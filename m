From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove usage of emulator for shell completions
Date: Tue, 15 Jul 2025 15:47:49 +0000
Message-ID: <422712.r3021056473@nixpkgs.nixlore.dev>
In-Reply-To: <422712@nixpkgs.nixlore.dev>
References: <422712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422712#pullrequestreview-3021056473
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this behaves wrong when the package has overrides. e.g. the completions shipped by `environment.systemPackages = [(bacon.overrideAttrs { src = ...; patches = ...; })];` don't reflect the src/patches specified in the override.
