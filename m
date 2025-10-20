From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Mon, 20 Oct 2025 15:01:48 +0000
Message-ID: <421125.c3422469164@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3422469164
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to hear @YorikSar, which gave his feedback and which encouraged me to move the logic into mkderivation and which offers the feature for everyone / languages, which was a bit too ambitious.

Even with the previous approach, we're introducing this dependency between `meta` and `src`, except before the change it was spread across different language ecosystems. I'm sure we can find or will run into similar issues with `src` in some Go/Python/Ruby packages as well.

I guess, we could start by just adding PURLs to `fetch*` functions so that as many `src` attributes contain them as possible and let tools decide what to do with that. Note that tools will have to recursively check if `src` has its own `src` with PURL (I counted over 300 such packages).
Maybe we could add a function that copies PURL from `src` to let maintainers write something like `meta.identifiers.purl = lib.purlFromSrc src`? It would be quite annoying to have to put this in each package though.
