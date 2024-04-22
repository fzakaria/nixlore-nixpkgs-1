From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] argc: support cross-compilation
Date: Mon, 22 Apr 2024 11:39:36 +0000
Message-ID: <305729.c2069175732@nixpkgs.nixlore.dev>
In-Reply-To: <305729@nixpkgs.nixlore.dev>
References: <305729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305729#issuecomment-2069175732
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin cross-compilation test cases are affected by #273442 and fails to evaluate (infinite recursion). Here are the reason why I still add them:
- OfBorg ignores evaluation failure of `<pkg>.passthru.tests`, and shows green as long as the package itself builds.
- Potential fixes are being worked on. Darwin argc.tests should benefit from them.
