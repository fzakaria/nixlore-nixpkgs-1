From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v8: 9.7.106.18 -> 12.5.227.9
Date: Wed, 29 May 2024 14:24:34 +0000
Message-ID: <314404.c2137548399@nixpkgs.nixlore.dev>
In-Reply-To: <314404@nixpkgs.nixlore.dev>
References: <314404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314404#issuecomment-2137548399
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`plv8` is going to be annoying:
* it requires some adjustments to take some v8 changes into account. From an initial look that does not seem too big but this is probably not the kind of patch we want to have to maintain...
* it looks like there are some naming conflicts between v8 and Postgres < 16
* upstream is unlikely to upgrade soon, they build/vendor v8 via [`v8-cmake`](https://github.com/bnoordhuis/v8-cmake) which is still using v8 11
* we do not have a nixpkgs maintainer for the `plv8` package anymore :cry:

The only viable way I see is to provide a `v8_11` based on [the vendored version of Node 20](https://github.com/nodejs/node/tree/v20.14.0/deps/v8) in order to get the recent security fixes. Hopefully it is close enough to what `plv8` expects and does not require too many build adjustments from the current `v8`.
