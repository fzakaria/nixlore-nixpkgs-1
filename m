From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: executing 'bash': Argument list too long
Date: Sun, 31 Dec 2023 12:27:43 +0000
Message-ID: <277861.c1872936751@nixpkgs.nixlore.dev>
In-Reply-To: <277861@nixpkgs.nixlore.dev>
References: <277861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277861#issuecomment-1872936751
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module list grows over time, so it would make sense to hit the limit at some point.
I suppose you could write the `"[ $modules ]"` expression to a `lazy-options-modules.nix` file and pass `--arg modules "import ./lazy-options-modules.nix"` to fix the problem.
I don't get why this derivation is called "lazy" though.
