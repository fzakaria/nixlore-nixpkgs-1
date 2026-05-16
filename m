From: "kolmodin" <kolmodin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape: fails to launch on aarch64-darwin
Date: Sat, 16 May 2026 13:07:58 +0000
Message-ID: <383860.c4466938689@nixpkgs.nixlore.dev>
In-Reply-To: <383860@nixpkgs.nixlore.dev>
References: <383860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383860#issuecomment-4466938689
X-GitHub-Login: kolmodin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I fixed it with with PR #520909.

The fault was with librsvg who didn't properly install its loader to be found by gdk-pixbuf. When inkscape couldn't load the svg icon it said it was "missing".
