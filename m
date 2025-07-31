From: "iwanb" <iwanb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robotframework-browser: init at 19.6.2
Date: Thu, 31 Jul 2025 19:54:36 +0000
Message-ID: <425503.c3141171017@nixpkgs.nixlore.dev>
In-Reply-To: <425503@nixpkgs.nixlore.dev>
References: <425503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425503#issuecomment-3141171017
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what's the best way to handle this, but FYI upstream [pins some packages like protobuf and grpcio](https://github.com/MarketSquare/robotframework-browser/blob/v19.6.2/Browser/requirements.txt), which means this package will break whenever these get updates in nixpkgs (or when you want to update this package but grpcio is not updated yet). They also understandably [don't want to support relaxing the version checks](https://github.com/MarketSquare/robotframework-browser/issues/3615). AFAIK the pinning is not really necessary, if we build the protobufs and run the tests it should be fine to relax it on our side, but of course it's better if we can honor it.

I also noticed they just released a new version which [moves to pyproject.toml](https://github.com/MarketSquare/robotframework-browser/blob/v19.7.0/pyproject.toml). It also updates grpcio, so that's a good example of the problem you'll get, now you have to wait for grpcio to be updated first, which will then break this merge request/package, then update to the new version to unbreak it.
