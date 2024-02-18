From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] calibre: build it from git source instead of tarball
Date: Sun, 18 Feb 2024 07:50:15 +0000
Message-ID: <289684.c1950993568@nixpkgs.nixlore.dev>
In-Reply-To: <289684@nixpkgs.nixlore.dev>
References: <289684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289684#issuecomment-1950993568
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have taken a look at the `https://code.calibre-ebook.com/ua-popularity` code path, and it seems that one can dump the whole thing as `json` after running `browser_data.get_data()`, and then jump to the logic here:

https://github.com/kovidgoyal/calibre/blob/master/setup/resources.py#L167

If [github search](https://github.com/search?q=repo%3Akovidgoyal%2Fcalibre+browser_data&type=code) is accurate, this is the only place that `browser_data` is ever used.

In any case, thank you for this epic rewrite!
