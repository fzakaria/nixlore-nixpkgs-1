From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `srcOnly` does not work with `stdenvAdapters` which set `env.NIX_CFLAGS_COMPILE`
Date: Mon, 25 Nov 2024 21:22:12 +0000
Message-ID: <269539.c2499063069@nixpkgs.nixlore.dev>
In-Reply-To: <269539@nixpkgs.nixlore.dev>
References: <269539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269539#issuecomment-2499063069
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i feel this is unsolvable... `srcOnly` uses `drvAttrs` which has `env` flatten into the toplevel attrset (not sure where in nixpkgs this step is done). and once they are there it's kind of hard to filter them out? Unless `srcOnly` filters everything and only keeps `src`, which I don't know is doable or not :thinking: 

the other option is to have the adapters check if `NIX_CFLAGS_COMPILE` is already set on the top level.
