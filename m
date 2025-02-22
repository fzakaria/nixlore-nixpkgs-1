From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Sat, 22 Feb 2025 03:14:32 +0000
Message-ID: <383282.c2675976851@nixpkgs.nixlore.dev>
In-Reply-To: <383282@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#issuecomment-2675976851
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sorry that it seems much of your feedback was remarking on how Nginx / Caddy are both setup

No worries. It might have helped if there was a code comment somewhere explaining that, but honestly I probably would have missed it anyways :p

There are some surprising things there that I certainly would *like* to understand (the fact that we seem to be generating self signed certs when our intent is to retrieve one via ACME (!)), but don't have to block this PR.

In your shoes, I *personally* would be inclined to drop options that don't make sense to me (such as the `useHost` option), and wait to see if anyone asks for it. https://discourse.nixos.org/t/pre-rfc-decouple-services-using-structured-typing/58257 should someday force us to agree on what a reverse http proxy in NixOS must do. This approach may conflict with advice you've gotten from other people, or your own personal inclinations ("Jeremy, I don't want to undo something I've already done just to wait for someone to ask me to do it again"). That's totally fine, too. I will give you a shipit on this PR either way (as soon as you figure out how to get h2o to reload its certs).
