From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cloud-sdk: 2nd fix for pyopenssl
Date: Mon, 02 Jun 2025 21:16:02 +0000
Message-ID: <413332.r2889962509@nixpkgs.nixlore.dev>
In-Reply-To: <413332@nixpkgs.nixlore.dev>
References: <413332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413332#pullrequestreview-2889962509
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd just set `doCheck = false;` in the override for `pyopenssl`. Overriding sources like this to use an old version rarely pass tests. The other option is to vendor in a complete copy of `pyopenssl` at this version from an old commit of Nixpkgs where the tests are passing.
