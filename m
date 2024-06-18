From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: flyctl-0.2.69
Date: Tue, 18 Jun 2024 05:34:28 +0000
Message-ID: <320658.c2175049134@nixpkgs.nixlore.dev>
In-Reply-To: <320658@nixpkgs.nixlore.dev>
References: <320658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320658#issuecomment-2175049134
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by a weird map merge implementation in the sentry-go SDK used by upstream, that is only hit when the tests are run with `-tags production`.

Upstream runs tests without the tag, and we have the tag in our derivation which propagates through to the tests

I will include a temporary fix as part of the `0.2.71` bump, and file upstream issues for both flyctl and sentry-go
