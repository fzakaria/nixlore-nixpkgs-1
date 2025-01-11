From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rustic: init module
Date: Sat, 11 Jan 2025 21:06:11 +0000
Message-ID: <372935.c2585412560@nixpkgs.nixlore.dev>
In-Reply-To: <372935@nixpkgs.nixlore.dev>
References: <372935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372935#issuecomment-2585412560
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait a minute.

This implementation calls `pkgs.sudo` from within units to auth against PostgreSQL, voilates primitives by calling `systemctl` also from within units, has fragile shell escaping and argument handling, is missing tests, wasn't done in consultation with the `rustic.meta.maintainers` (@NobbZ and @philipmw) and merged after ~4 hours on a "Only with more usage will we get more feedback."-basis.

Reverting.
