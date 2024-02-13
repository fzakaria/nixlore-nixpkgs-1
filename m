From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ldso: avoid instance of nixpkgs
Date: Tue, 13 Feb 2024 11:59:22 +0000
Message-ID: <288509.c1941354604@nixpkgs.nixlore.dev>
In-Reply-To: <288509@nixpkgs.nixlore.dev>
References: <288509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288509#issuecomment-1941354604
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I don't yet understand is why it would eval pkgsi686Linux when `lsdo = null`. Shouldn't it should remain a thunk in that case?

Because it still needs to generate a rule deleting the previously existing link, and the file path of that rule is determined from `pkgsi686Linux`

> Another thing we might look into is to see whether these variables we need are available through other means. Since this is x86_64-only, we could take `libDir` from `lib.systems.elaborate "i686-linux"` for instance.

I like this idea better. Perhaps we can add the other needed information to the system elaboration as well?

> I don't like defining such values in multiple places. OTOH, this value is pretty much constant.

I also don't like hardcoding it here, in the long term. But it's a reasonable stopgap measure, in my view.
