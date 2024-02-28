From: "bobrippling" <bobrippling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ebusd service sets all logs to `notice`-level
Date: Wed, 28 Feb 2024 22:57:46 +0000
Message-ID: <292131.c1970058744@nixpkgs.nixlore.dev>
In-Reply-To: <292131@nixpkgs.nixlore.dev>
References: <292131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292131#issuecomment-1970058744
X-GitHub-Login: bobrippling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @nathan-gs, yes I'm thinking the final `all` directive is overriding all the others, so I guess it is a quirk of the upstream.

I like the idea of leaving it out, or we could have it at the start of the [log arguments (just after `--scanconfig`)](https://github.com/NixOS/nixpkgs/blob/592047fc9e4f7b74a4dc85d1b9f5243dfe4899e3/nixos/modules/services/home-automation/ebusd.nix#L18), which will allow configuration of an `all` level, with the ability to override it for specific areas, as subsequent arguments. Wdyt?

(although having said that, I guess we always pass the other `--log=<area>:<level>` areas, so perhaps dropping `all` is simpler, leaving the nixos config to default each area)

---

I'm happy to make the PR if you'd be ok with either of those approaches
