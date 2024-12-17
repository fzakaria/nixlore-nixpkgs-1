From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustls-libssl: init at 0.2.1
Date: Tue, 17 Dec 2024 15:06:49 +0000
Message-ID: <363932.c2548699795@nixpkgs.nixlore.dev>
In-Reply-To: <363932@nixpkgs.nixlore.dev>
References: <363932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363932#issuecomment-2548699795
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I'm wondering, can this package simply be used like `somePackage.override { openssl = rustls-libssl; }` or is it more involved?
> 
> Edit: just tried it for curl and nginx. curl complains about missing `SSL_get0_group_name` but nginx builds.

Yes, that's the intended usage. Not sure why curl doesn't work, because upstream does list it as tested on Ubuntu. But it definitely doesn't cover the full API surface of OpenSSL right now.
