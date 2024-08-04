From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.nose: Fix nosetests distutils command
Date: Sun, 04 Aug 2024 12:04:25 +0000
Message-ID: <332225.c2267518373@nixpkgs.nixlore.dev>
In-Reply-To: <332225@nixpkgs.nixlore.dev>
References: <332225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332225#issuecomment-2267518373
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The compatibility patch looks fine, but is there a reason you need `setup.py nosetests` specifically rather than just running `nosetests` directly? https://github.com/NixOS/nixpkgs/issues/331159 is going to break `setup.py test` next staging cycle, and we’re [working on getting rid of nose](https://github.com/NixOS/nixpkgs/issues/326513) anyway, so I’m not sure if we want to put much effort into fixing it up. That said, it shouldn’t hurt anything, so if you need it to migrate that’s fine by me. There’s a `nose2pytest` package now that you may find useful.
