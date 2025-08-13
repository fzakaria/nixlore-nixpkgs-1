From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: 1.86.0 -> 1.87.0
Date: Wed, 13 Aug 2025 18:43:58 +0000
Message-ID: <407444.c3185074476@nixpkgs.nixlore.dev>
In-Reply-To: <407444@nixpkgs.nixlore.dev>
References: <407444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407444#issuecomment-3185074476
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the case of Fractal, they upgraded to the newer version of matrix-rust-sdk which depends on 1.88, but is where the important security fixes come in. So no, there's not really a trivial way to just backport the security fix.

For kanidm, there are multiple dependencies that want 1.87+. While not technically a security fix, we do follow upstream's support lifecycle and backport upgrades. Since it's a security important tool, I'd much prefer to continue to stick to what upstream supports.
