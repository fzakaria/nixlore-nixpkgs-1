From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Minimal: remove dependency on pkg-config + add withMinimal flag
Date: Fri, 27 Jun 2025 21:25:13 +0000
Message-ID: <417581.c3014384459@nixpkgs.nixlore.dev>
In-Reply-To: <417581@nixpkgs.nixlore.dev>
References: <417581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417581#issuecomment-3014384459
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps it would be a good idea to avoid adding a bunch of independent `withFoo` flags here that are unlikely to see much use outside of the minimal variant? It might be possible to cut down on the existing set too, and just condition on the minimal flag directly.

(FWIW it looks like we have a few instances of `enableMinimal` and `minimal`, and one each of `withMinimal` and `isMinimalBuild`. `whenMinimal` looks like a typo to me personally.)
