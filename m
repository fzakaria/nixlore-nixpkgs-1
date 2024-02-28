From: "jmarmstrong1207" <jmarmstrong1207@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gxml: init at 0.20.3
Date: Wed, 28 Feb 2024 23:03:16 +0000
Message-ID: <292024.c1970064139@nixpkgs.nixlore.dev>
In-Reply-To: <292024@nixpkgs.nixlore.dev>
References: <292024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292024#issuecomment-1970064139
X-GitHub-Login: jmarmstrong1207
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc foo.c $(pkg-config gxml-0.20 --cflags --libs)

I got it to find gxml. Planify already uses meson but for some reason it was adding gxml-0.20/include in the path folder when it should've been doing gxml-0.20-dev/include. I fixed it by removing "dev" in the outputs array. 

Edit: The issue is with gxml itself. gxml has a PR to fix this issue with Nix https://gitlab.gnome.org/GNOME/gxml/-/merge_requests/24, so I could change the derivation to point to this gitlab instead.
