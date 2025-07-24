From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-mobile: update and refactor
Date: Thu, 24 Jul 2025 23:12:41 +0000
Message-ID: <418920.c3115285295@nixpkgs.nixlore.dev>
In-Reply-To: <418920@nixpkgs.nixlore.dev>
References: <418920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418920#issuecomment-3115285295
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TBH, I'm not that familiar with updateScript myself either .. but don't they usually just bottom out at a sed replace from old version / hash to new? Or maybe sometimes a json file getting replaced?

As long as the `updateScript` is created in scope of the local variable, why wouldn't it be able to access it?

Or is the question about passthru not working with `wrapFirefox`?
In this case, we can always work around with `... // { updateScript = ...; }`

And bad comes to worse, why not just pass through all relevant attributes? (src?, pname?, version?)

Anywho, no time to dig into this, r/n, but happy to review and learn :-)

https://github.com/NixOS/nixpkgs/tree/master/pkgs/common-updater
https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+updateScript+%3D&type=code&p=1
