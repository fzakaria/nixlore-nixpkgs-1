From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snippetexpander: init at 1.0.1
Date: Mon, 04 Dec 2023 21:59:27 +0000
Message-ID: <269750.c1839554337@nixpkgs.nixlore.dev>
In-Reply-To: <269750@nixpkgs.nixlore.dev>
References: <269750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269750#issuecomment-1839554337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, I wonder, if I didn't use `buildGoModule`, and created a single `snippetexpander` package with the dependencies for all of the binaries in it and let `make` do its thing, would that open it up to using multiple outputs?

You want to use buildGoModule because otherwise you need to create the fod and vendor directory manually which is a pain.

I think upstream should just share the go.mod's for all packages and build the different binaries from different subdirs. See https://github.com/sapcc/gatekeeper-addons/ for an example of that.
