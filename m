From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.libconfig: fix unstable store path dependency in test
Date: Tue, 31 Oct 2023 15:05:45 +0000
Message-ID: <264581.c1787404942@nixpkgs.nixlore.dev>
In-Reply-To: <264581@nixpkgs.nixlore.dev>
References: <264581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264581#issuecomment-1787404942
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, it turns out the original PR was just missing an `outputHash` as it was supposed to be a FOD and you need all three attrs ([which could be clearer in the docs](https://nixos.org/manual/nix/stable/language/advanced-attributes.html?highlight=outputHash#adv-attr-outputHash)). 

Still, a FOD in a test is a bit scary since it gets cached in the Nix store and keyed by the `outputHash`, so I think this is the way to go even if it is a bit more roundabout.
