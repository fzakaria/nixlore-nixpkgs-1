From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: tab completes filenames for arg1 on fish
Date: Wed, 18 Jun 2025 14:46:44 +0000
Message-ID: <417690.c2984519198@nixpkgs.nixlore.dev>
In-Reply-To: <417690@nixpkgs.nixlore.dev>
References: <417690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417690#issuecomment-2984519198
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not too familiar with how `fish` generates completion. Right now we use https://github.com/iterative/shtab project to generate shell completions, but [we don't generate it for `fish`](https://github.com/NixOS/nixpkgs/blob/7565845349e67c2404308df38e5ba06340d9741b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix#L71-L73) since there is no support yet: https://github.com/iterative/shtab/pull/174.

So I am not sure why `fish` is doing that. Maybe it is trying to use the `bash` completions wrongly? Or maybe by default it just complete with files?
