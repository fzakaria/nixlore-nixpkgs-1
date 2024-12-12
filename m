From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] speechd: introduce minimal variant, use it everywhere, inject big variant impurely
Date: Thu, 12 Dec 2024 07:42:34 +0000
Message-ID: <329658.c2538036088@nixpkgs.nixlore.dev>
In-Reply-To: <329658@nixpkgs.nixlore.dev>
References: <329658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329658#issuecomment-2538036088
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That environment variable gets picked up by libspeechd in applications. The whole thing was actually an attempt to _reduce_ closure size - previously you'd just get speechd as a single package, including the gigabytes of voice data; now individual applications only depend on the library, and the daemon and voice data are separate and late bound, so you can disable them.
