From: "kwinz" <kwinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openssl: 3.4.1 -> 3.5.0
Date: Tue, 15 Apr 2025 10:08:14 +0000
Message-ID: <397123.c2804531675@nixpkgs.nixlore.dev>
In-Reply-To: <397123@nixpkgs.nixlore.dev>
References: <397123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397123#issuecomment-2804531675
X-GitHub-Login: kwinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to this upstream comment https://github.com/openssl/openssl/issues/27282#issuecomment-2800768060 the known issue only affects QUIC servers. QUIC server functionality is a new feature in 3.5.0.

So AFAIK no existing code should break when upgrading from 3.4.1 to 3.5.0.

The 3.4.0 and 3.4.1 releases were 4 months apart. It would be suboptimal to have to potentially wait multiple months to get a 3.5.1 release before we can use the new PCQ crypto in unstable because some other new broken feature was not a blocker for the upstream release.

There is also now a 2 line patch that supposedly fixes the bug.
