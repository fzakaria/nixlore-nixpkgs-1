From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 2.3.5 -> 2.3.6, fix tests
Date: Tue, 17 Jun 2025 07:03:52 +0000
Message-ID: <416177.c2979181908@nixpkgs.nixlore.dev>
In-Reply-To: <416177@nixpkgs.nixlore.dev>
References: <416177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416177#issuecomment-2979181908
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out the test crashes, the root cause is https://github.com/denoland/deno/pull/29470. A prebuilt esbuild binary is now required for around half the tests, so I set that up in `preCheck`.

Also addressed the `x86_64-linux` crashes reported at https://github.com/NixOS/nixpkgs/issues/417331.

@06kellyjac @limwa I would appreciate your review and tests
