From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hook.sh: split out `cmakeDefaultFlags`
Date: Wed, 10 Sep 2025 10:19:11 +0000
Message-ID: <335682.c3274290655@nixpkgs.nixlore.dev>
In-Reply-To: <335682@nixpkgs.nixlore.dev>
References: <335682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335682#issuecomment-3274290655
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg fails to build `cmakeMinimal`, complaining about unbound Bash variable `CXX`.

The `CC` and `CXX` environment variables seem to be set by the setup hook provided by the CC wrapper, which is sourced after sourcing our `cmake` setup hooks.
