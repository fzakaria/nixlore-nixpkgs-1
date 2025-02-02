From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.acme is very flaky
Date: Sun, 02 Feb 2025 02:06:48 +0000
Message-ID: <374792.c2629203727@nixpkgs.nixlore.dev>
In-Reply-To: <374792@nixpkgs.nixlore.dev>
References: <374792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374792#issuecomment-2629203727
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have committed my work so far: https://github.com/NixOS/nixpkgs/pull/378705 More details there on what I did. Eager for feedback at this stage.

I did encounter a build failure locally where httpd was not running when renewal was attempted. This pertains to point 4 in my [earlier comment](https://github.com/NixOS/nixpkgs/issues/374792#issuecomment-2601075090), and `systemctl list-dependencies acme-$domain.service` confirms that there is a race due to the lack of a dependency between the cert renewal and the web server(s). There may be something in #340136 that will help but I have yet to review it.

Other than this flake (which exists in all web server tests), the core http01-builtin and dns01 tests should be race free, and in the future having the tests separated out like this means we can disable some as necessary whilst maintaining some testing of the ACME module.
