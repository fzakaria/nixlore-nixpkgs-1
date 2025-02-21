From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: python3.12-torch is marked as broken, refusing to evaluate.
Date: Fri, 21 Feb 2025 04:16:11 +0000
Message-ID: <379354.c2673367508@nixpkgs.nixlore.dev>
In-Reply-To: <379354@nixpkgs.nixlore.dev>
References: <379354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379354#issuecomment-2673367508
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that the current nix package for pytorch depends on rocmPackages_5, which hasn't been fixed for dangling symlink; if it were swapped to use rocmPackages_6, then it would work.
