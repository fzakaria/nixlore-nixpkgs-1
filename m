From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/test-driver: fix reading command output for other distros
Date: Sat, 15 Feb 2025 10:07:05 +0000
Message-ID: <382260.r2619369637@nixpkgs.nixlore.dev>
In-Reply-To: <382260@nixpkgs.nixlore.dev>
References: <382260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382260#pullrequestreview-2619369637
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think the previous behavior is better. IMO, the real fix is to make sure we're always invoking qemu/using the serial console in the same way (namely, where stderr gets printed to qemu's output, rather than the socket the test driver reads).
