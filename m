From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.systemd-initrd-bridge: fix failing test
Date: Fri, 13 Sep 2024 13:38:23 +0000
Message-ID: <341298.c2348986404@nixpkgs.nixlore.dev>
In-Reply-To: <341298@nixpkgs.nixlore.dev>
References: <341298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341298#issuecomment-2348986404
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What change brought this problem about?

I wish the test nodes still had `options` exposed so it was easier to introspect something like `definitionsWithLocations`! But I tracked it down to the change that assigns ipv6 addresses to all test nodes (c6f6c282181d5c6fb8f63d95738b97b09f25c945), and since this particular test was only setting ipv4 addresses to empty, it did not address ipv6 addresses being set by that change.
