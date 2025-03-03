From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: allow customisations of SystemCallFilter
Date: Mon, 03 Mar 2025 10:32:48 +0000
Message-ID: <386345.c2693927907@nixpkgs.nixlore.dev>
In-Reply-To: <386345@nixpkgs.nixlore.dev>
References: <386345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386345#issuecomment-2693927907
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would also be a good idea to allow disabling systemCallFilters entirely with systemCallFilter.enable = false;. This way we have a quick method to rule out filters during debugging a service.

That should be doable with `systemCallFilters = mkForce {};`.
While there's no `enable` syscall so far, it would be kinda awkward to mix this with syscall filter declarations. Also, having another level of options to remember feels kinda clunky, so I'd prefer to stick to that.
