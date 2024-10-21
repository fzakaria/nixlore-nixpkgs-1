From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nginx: add strictTransportSecurity options
Date: Mon, 21 Oct 2024 21:05:36 +0000
Message-ID: <350302.c2427717779@nixpkgs.nixlore.dev>
In-Reply-To: <350302@nixpkgs.nixlore.dev>
References: <350302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350302#issuecomment-2427717779
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something else I considered: config warnings or assertions. I didn't add any because they seem kind of obnoxious if they ever have false positives, they're mostly kind of obvious instead of something subtle that could trip people up, and trusting the user to know what they're doing seems good, at least when they don't have an easy option to say "shut up, I know what I'm doing". But here are the ones I considered:

- complain if `strictTransportSecurity.enable && !hasSSL` -- but maybe there's some proxied setup where it makes sense for nginx to add the header even though SSL termination is somewhere else?
- `includeSubdomains && !enable` -- here, in contrast to the above, the `includeSubdomains` setting is actually useless, but it might still be convenient if you're doing something like "merge these defaults into every vhost, but then disable HSTS for this one in particular"
- `preload = true` when `seconds` or `includeSubdomains` don't meet Google's standards. I think this one I'm a bit more on the fence but it'll be annoying if Google's standards ever change, it doesn't really cause any harm to have the setting wrong, and people will need to go via the form submission website anyway, which will tell them what they need to know.
