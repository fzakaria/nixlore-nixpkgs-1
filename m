From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Sat, 18 Oct 2025 17:08:40 +0000
Message-ID: <421125.c3418668213@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3418668213
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke nixpkgs-review on aarch64-linux with a thunderbird-bin error, because on aarch64-linux there's no thunderbird-bin, so thunderbird-bin.src errors. I think nixpkgs-review tries to grab the full meta which then errors because meta now depends on src.

Yes this really is the only package that has this problem. To reproduce: `nix eval --json -f /path/to/nixpkgs --argstr system aarch64-linux thunderbird-bin.meta`

How should we fix this?

cc @lovesegfault
