From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Test the perf impact of inheriting from lib
Date: Sun, 12 Nov 2023 02:17:45 +0000
Message-ID: <266886.c1806978095@nixpkgs.nixlore.dev>
In-Reply-To: <266886@nixpkgs.nixlore.dev>
References: <266886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266886#issuecomment-1806978095
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you considered that this is a space vs time trade-off, and we have a lot of code that isn't library code in the hot path? Should those thunks have larger closures just so that we can save a couple nanoseconds when we _maybe_ need something for the second time?

It's not hard to add an 8-bit counter indicating how many times a code block has been entered.
