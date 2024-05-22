From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] doc: autogenerate python interpreter table
Date: Wed, 22 May 2024 13:49:43 +0000
Message-ID: <313408.c2124850413@nixpkgs.nixlore.dev>
In-Reply-To: <313408@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408#issuecomment-2124850413
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`outPath` was the one thing I was suspicious of and forgot to test the script without `export NIXPKGS_ALLOW_INSECURE=1`. If you run it without the `value.outPath == pkgs.${interpreter}.outPath` expression, you don't need the insecure flag, but it obviously gets the wrong answer. I was mostly trying to figure out if I could simplify the logic. If we can resolve the insecure/outPath issue, I think we have something really nice.
