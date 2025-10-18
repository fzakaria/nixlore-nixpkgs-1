From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Sat, 18 Oct 2025 18:11:53 +0000
Message-ID: <421125.c3418715672@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3418715672
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the actual thing this breaks is `config.checkMeta = true` which is set by nixpkgs-review and causes thunderbird-bin.meta.available to error out on aarch64-linux.

AFAICT the thunderbird-bin variants are the only packages affected, but note that that doesn't mean it's the right solution to fix thunderbird-bin. It might mean we shouldn't have made meta depend on src to begin with, or maybe we should have been checking this in CI, or...
