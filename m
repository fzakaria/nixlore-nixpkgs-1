From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/vaultwarden-litestream: init
Date: Fri, 25 Jul 2025 21:21:49 +0000
Message-ID: <421944.c3120402461@nixpkgs.nixlore.dev>
In-Reply-To: <421944@nixpkgs.nixlore.dev>
References: <421944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421944#issuecomment-3120402461
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your review and suggestions. After reviewing additional existing tests to understand the conventions and incorporating your feedback, I've addressed all the feedback and substantially revised the test.

As for whether to have a test versus wiki documentation, this integration is relatively fragile in that it requires specific permissions, service ordering, and database settings to work correctly, so the test's value (beyond documentation) lies in regression detection. As an intended user of this integration, I value ensuring that the integration doesn't break as both services evolve, including when there are changes in: Vaultwarden systemd unit configuration, Litestream permissions, NixOS module defaults, or systemd behavior. Without this test, breaking changes would be more likely to be discovered when users' backups fail in production or disaster recovery. Admittedly, I could also run the test on my own, but then service/package maintainers and other users wouldn't benefit from it.
