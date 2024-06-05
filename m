From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: use upstream's default cryptographic algorithms
Date: Wed, 05 Jun 2024 13:13:32 +0000
Message-ID: <316934.c2149862220@nixpkgs.nixlore.dev>
In-Reply-To: <316934@nixpkgs.nixlore.dev>
References: <316934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316934#issuecomment-2149862220
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mozilla has fired their security team who was in charge of config recommendations back in 2020.

That's sad to hear. :/

I'm happy with upstream's recommendations, but it sounds like some would prefer the recommendations of others (which is fine/great, and a strength of FOSS; different people have different views). To those people, is there any published guide that you prefer? Unless we can point to one, I'd be inclined to leave that option out for now, and it can be added if/when a suitable alternative is found.

If it's not published/maintained, then it might be better placed in one's own config.

For those seeking an sshd with reduced attack surface, and who have the luxury of only supporting modern clients (as I do, in some environments), consider `services.openssh.package = pkgs.opensshPackages.openssh.override { linkOpenssl = false; }`. This sshd has no OpenSSL in its memory, and only (?) supports AES, chacha20-poly1305, curve25519-sha256 and chacha20-poly1305 and curve25519-sha256.
