From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wikiman: build actual sources
Date: Thu, 05 Jun 2025 17:13:15 +0000
Message-ID: <414184.c2945332310@nixpkgs.nixlore.dev>
In-Reply-To: <414184@nixpkgs.nixlore.dev>
References: <414184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414184#issuecomment-2945332310
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I briefly looked at it and I think we do need to package each "source" separately. They have a [really cursed](https://github.com/filiparag/wikiman/blob/master/Makefile#L184-L187) (I mean, who parses JSON via awk, via an awk script that's been compressed by xz and encoded with Base64 no less?!) way of fetching and building that we can simply rewrite using jq and turn into an update script, and then we can produce a package set out of that
